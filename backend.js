/* Connects the page to Supabase: accounts, posts, workshops, requests, files. Access rules live in setup.sql, not here. */
window.WF = (() => {
  const C = window.WORKSHOP_CONFIG || {}, url = String(C.SUPABASE_URL || '').trim().replace(/\/+$/, ''), key = String(C.SUPABASE_KEY || '').trim();
  let problem = '';
  const secret = () => { if (key.startsWith('sb_secret_')) return true; try { return JSON.parse(atob(key.split('.')[1].replace(/-/g, '+').replace(/_/g, '/'))).role === 'service_role' } catch { return false } };
  if (!/^https?:\/\/[^\s/]+$/.test(url) || !key || key.startsWith('PASTE')) problem = 'This website isn’t connected yet. Its owner needs to fill in config.js.';
  else if (secret()) problem = 'config.js holds the secret key. Replace it with the publishable key, and create a new secret key in Supabase, because this one is now public.';
  else if (!window.supabase) problem = 'Part of this website is missing: vendor/supabase.js.';
  const keepLogin = v => { try { localStorage.setItem('wf-keep', v ? '1' : '0') } catch { } };
  const store = {
    getItem: k => { try { return localStorage.getItem(k) ?? sessionStorage.getItem(k) } catch { return null } },
    setItem: (k, v) => { try { const keep = localStorage.getItem('wf-keep') !== '0'; (keep ? localStorage : sessionStorage).setItem(k, v); (keep ? sessionStorage : localStorage).removeItem(k) } catch { } },
    removeItem: k => { try { localStorage.removeItem(k); sessionStorage.removeItem(k) } catch { } }
  };
  const linkError = /error_description=([^&]+)/.exec(location.hash)?.[1];
  const sb = problem ? null : window.supabase.createClient(url, key, { auth: { storage: store, detectSessionInUrl: true, persistSession: true } });
  const home = location.origin + location.pathname;
  const ok = r => { if (r.error) throw r.error; return r.data };
  let me = '', admin = false;
  const jobs = new Set(), listed = new Set(), raw = k => k.includes('_') ? k.slice(k.lastIndexOf('_') + 1) : k;
  const ms = t => Date.parse(t) || 0, IDS = 100;

  /* everything this person may see, in the shapes the page uses */
  const load = async () => {
    const F = 'id,owner,vis,data,created,profiles!posts_owner_fkey(name)';
    const [prof, adm, priv, own, open, shops, J, M] = await Promise.all([
      sb.from('profiles').select('name').eq('id', me).maybeSingle(), sb.rpc('is_admin'),
      sb.from('private_items').select('id,data').limit(1000),
      sb.from('posts').select(F).eq('owner', me).order('created', { ascending: false }).limit(IDS),
      sb.from('posts').select(F).eq('vis', 'public').neq('owner', me).order('created', { ascending: false }).limit(IDS),
      sb.from('shops').select('id,owner,data,verified').limit(1000),
      sb.from('jobs').select('*').order('created', { ascending: false }).limit(200),
      sb.from('job_msgs').select('*').order('created', { ascending: false }).limit(500)
    ].map(q => q.then(ok)));
    const posts = [...own, ...open], ids = posts.map(p => p.id), by = new Map(posts.map(p => [p.id, p.owner]));
    const [coms, likes] = ids.length ? await Promise.all([
      sb.from('comments').select('id,post,owner,body,created,profiles!comments_owner_fkey(name)').in('post', ids).order('created', { ascending: false }).limit(1000).then(ok),
      sb.from('likes').select('post,owner,profiles!likes_owner_fkey(name)').in('post', ids).limit(1000).then(ok)]) : [[], []];
    admin = adm === true; jobs.clear(); listed.clear();
    const items = priv.map(r => ({ ...r.data, id: r.id })), pub = {}, who = (u, p) => pub[u] ??= { name: p?.name, posts: [], likes: [], coms: [] };
    const K = id => by.get(id) + '_' + id, mineK = id => by.get(id) === me ? id : K(id);
    for (const p of posts) {
      if (p.owner === me) items.push({ ...p.data, id: p.id, kind: 'post', vis: p.vis, at: ms(p.created) });
      if (p.vis === 'public') who(p.owner, p.profiles).posts.push({ ...p.data, id: p.id, at: ms(p.created) });
    }
    for (const c of coms) c.owner === me ? items.push({ id: c.id, kind: 'com', by: 'me', on: mineK(c.post), text: c.body, at: ms(c.created) }) : who(c.owner, c.profiles).coms.push({ id: c.id, on: K(c.post), text: c.body, at: ms(c.created) });
    for (const l of likes) l.owner === me ? items.push({ id: 'like-' + mineK(l.post), kind: 'mark' }) : who(l.owner, l.profiles).likes.push(K(l.post));
    const names = new Map(), dir = [];
    for (const j of J) { jobs.add(j.id); names.set(j.id, j.base); items.push({ ...j.base, ...j.state, id: j.id, kind: 'req', shop: j.shop, driver: j.driver, owner: j.shop_owner, at: ms(j.created) }) }
    for (const m of M) items.push({ id: m.id, kind: 'com', on: m.job, by: m.side === 'shop' ? 'shop' : 'me', author: m.author, name: m.side === 'shop' ? names.get(m.job)?.shopName : names.get(m.job)?.name, text: m.body, at: ms(m.created) });
    for (const s of shops) { const x = { ...s.data, id: s.id, kind: 'shop', owner: s.owner, verified: s.verified, listed: true }; if (s.owner === me) { listed.add(s.id); items.push(x) } else dir.push(x) }
    return { name: prof?.name || 'You', items, pub, dir, admin };
  };
  const loadLive = async () => ok(await sb.from('live').select('owner,data').gte('updated', new Date(Date.now() - 18e4).toISOString()).limit(50));

  /* saving one thing: each kind has its own table */
  const set = async x => {
    const { id, kind, dirty, ...d } = x;
    if (kind === 'post') { const { vis, at, ...data } = d; return ok(await sb.from('posts').upsert({ id, vis: vis === 'public' ? 'public' : 'private', data })) }
    if (kind === 'com' && jobs.has(d.on)) return ok(await sb.from('job_msgs').insert({ id, job: d.on, side: d.by === 'shop' ? 'shop' : 'driver', body: d.text }));
    if (kind === 'com' && raw(d.on)[0] === 'p') return ok(await sb.from('comments').insert({ id, post: raw(d.on), body: d.text }));
    if (kind === 'mark' && id.startsWith('like-')) return ok(await sb.from('likes').upsert({ post: raw(id.slice(5)) }, { ignoreDuplicates: true }));
    if (kind === 'req' && jobs.has(id)) return ok(await sb.from('jobs').update({ state: { step: d.step, mech: d.mech, eta: d.eta, log: (d.log || []).slice(-12) } }).eq('id', id));
    if (kind === 'req' && d.owner) { const { step, log, mech, eta, owner, driver, at, shop, ...base } = d; ok(await sb.from('jobs').insert({ id, shop, base })); jobs.add(id); return }
    if (kind === 'shop') {
      const { listed: on, owner, verified, ...data } = d;
      if (on) { ok(await sb.from('shops').upsert({ id, data })); listed.add(id); return ok(await sb.from('private_items').delete().eq('id', id)) }
      if (listed.has(id)) { ok(await sb.from('shops').delete().eq('id', id).eq('owner', me)); listed.delete(id) }
      return ok(await sb.from('private_items').upsert({ id, data: { ...data, kind } }));
    }
    return ok(await sb.from('private_items').upsert({ id, data: { ...d, kind } }));
  };
  const del = async x => {
    const { id, kind } = x;
    if (kind === 'post') return ok(await sb.from('posts').delete().eq('id', id).eq('owner', me));
    if (kind === 'com' && jobs.has(x.on)) return ok(await sb.from('job_msgs').delete().eq('id', id));
    if (kind === 'com' && raw(x.on)[0] === 'p') return ok(await sb.from('comments').delete().eq('id', id));
    if (kind === 'mark' && id.startsWith('like-')) return ok(await sb.from('likes').delete().eq('post', raw(id.slice(5))).eq('owner', me));
    if (kind === 'req' && jobs.has(id)) return ok(await sb.rpc('hide_job', { job_id: id }));
    if (kind === 'shop' && listed.has(id)) return ok(await sb.from('shops').delete().eq('id', id).eq('owner', me));
    return ok(await sb.from('private_items').delete().eq('id', id));
  };

  /* files: kept as "<owner>~<random>.<type>" in posts, saved under <owner>/<random>.<type> */
  const EXT = { 'image/jpeg': 'jpg', 'image/png': 'png', 'image/webp': 'webp', 'image/gif': 'gif', 'video/mp4': 'mp4', 'video/webm': 'webm' };
  const files = {
    upload: async (blob, o) => {
      const type = o?.type || blob.type, name = [...crypto.getRandomValues(new Uint8Array(18))].map(b => b.toString(16).padStart(2, '0')).join('') + '.' + (EXT[type] || 'bin');
      const r = await sb.storage.from('media').upload(me + '/' + name, blob, { contentType: type, cacheControl: '31536000' });
      if (r.error) { const m = String(r.error.message || ''), s = Number(r.error.statusCode || r.error.status); throw { code: s === 413 || /maximum allowed size/i.test(m) ? 'too_large' : /quota|exceed/i.test(m) ? 'quota_or_state' : s === 429 ? 'rate_limited' : s >= 500 || !s ? 'store_unavailable' : 'upstream_error', message: m } }
      return { id: me + '~' + name };
    },
    delete: async id => ok(await sb.storage.from('media').remove([id.replace('~', '/')]))
  };
  const watch = (all, live) => {
    const ch = sb.channel('site');
    for (const table of ['posts', 'comments', 'likes', 'shops', 'jobs', 'job_msgs', 'live']) ch.on('postgres_changes', { event: '*', schema: 'public', table }, table === 'live' ? live : all);
    ch.subscribe(); return () => sb.removeChannel(ch);
  };
  const erase = async () => {
    for (let i = 0; i < 50; i++) { const l = ok(await sb.storage.from('media').list(me, { limit: 100 })); if (!l.length) break; ok(await sb.storage.from('media').remove(l.map(f => me + '/' + f.name))) }
    ok(await sb.rpc('delete_me')); await sb.auth.signOut({ scope: 'local' });
  };
  return {
    problem, contact: String(C.CONTACT_EMAIL || ''), maxMB: Math.min(Math.max(Number(C.MAX_FILE_MB) || 45, 5), 5000), poll: Number(C.POLL_SECONDS) || 30,
    linkError: linkError ? decodeURIComponent(linkError.replace(/\+/g, ' ')) : '', media: id => url + '/storage/v1/object/public/media/' + String(id).split('~').map(encodeURIComponent).join('/'),
    onAuth: f => sb.auth.onAuthStateChange((e, s) => { setTimeout(() => f(e, s?.user || null), 0) }), use: u => { me = u }, load, loadLive, set, del, files, watch, erase, keepLogin,
    live: { set: async d => ok(await sb.from('live').upsert({ owner: me, data: d })), delete: async () => ok(await sb.from('live').delete().eq('owner', me)) },
    report: async k => { const r = await sb.from('reports').insert({ post: raw(k) }); if (r.error && r.error.code !== '23505') throw r.error },
    takeDown: async k => ok(await sb.from('posts').delete().eq('id', raw(k))), rename: async n => ok(await sb.from('profiles').update({ name: n }).eq('id', me)),
    signUp: async (name, email, password) => ok(await sb.auth.signUp({ email, password, options: { data: { name }, emailRedirectTo: home } })),
    login: async (email, password) => ok(await sb.auth.signInWithPassword({ email, password })), logout: () => sb.auth.signOut({ scope: 'local' }),
    forgot: async email => ok(await sb.auth.resetPasswordForEmail(email, { redirectTo: home })),
    resend: async email => ok(await sb.auth.resend({ type: 'signup', email, options: { emailRedirectTo: home } })),
    setPassword: async password => { ok(await sb.auth.updateUser({ password })); await sb.auth.signOut({ scope: 'others' }) }
  };
})();
