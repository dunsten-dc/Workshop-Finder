# Workshop-Finder
To look for workshop
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8">
<title>Workshop finder</title>
<meta name="claude:search" content="A website for finding a car workshop or mobile mechanic anywhere in Malaysia. Drivers pick a state and town, filter real workshops by distance, problem and opening hours, estimate repair prices, send a request, follow it, and keep a service history; workshop staff answer from a shared desk. Orange dusk scene with a turquoise tow truck. Also a breakdown help, car repair directory or roadside assistance app.">
<meta name="viewport" content="width=device-width,initial-scale=1">
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Overpass:wght@400;600;700;800&display=swap">
<style>
/* Road-sign lettering, dusk orange, asphalt, tow-truck turquoise */
:root{color-scheme:light dark;--bg:light-dark(#fff,#1b1a20);--ink:light-dark(#211f27,#f6f1ee);--mute:light-dark(#5d5965,#bdb6bf);--line:light-dark(#dcd6d8,#45414d);--soft:light-dark(#ffece3,#2b2731);--act:light-dark(#b8340c,#ff9a72);--or:#ff6f3c;--asph:#26232d;--tq:#19cfc0;--ok:light-dark(#00756b,#4fe0d3)}
:root[data-theme=light]{color-scheme:light}:root[data-theme=dark]{color-scheme:dark}
*{box-sizing:border-box;min-width:0}[hidden]{display:none!important}
body{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 Overpass,"Trebuchet MS",sans-serif;overflow-x:clip}
h1,h2,h3{line-height:1.1;margin:0;font-weight:800}h2{font-size:clamp(30px,5vw,42px)}h3{font-size:20px}p{margin:0}a{color:var(--act)}
button,input,select,textarea{font:inherit;color:inherit}button{cursor:pointer}:focus-visible{outline:3px solid var(--ok);outline-offset:2px}
.w{max-width:1200px;margin:auto;padding:0 max(16px,4vw)}.sec{padding-block:36px 56px}.lead{color:var(--mute);max-width:66ch;margin-top:8px}
.b{min-height:46px;padding:9px 18px;border:2px solid var(--act);border-radius:8px;background:none;color:var(--act);font-weight:700;text-decoration:none;display:inline-flex;align-items:center;justify-content:center;text-align:center}
.b.go{background:var(--tq);border-color:var(--tq);color:#1c1a22}.b.q{border-color:var(--line);color:var(--ink)}
.r{display:flex;flex-wrap:wrap;gap:10px;align-items:center}.m{color:var(--mute)}.s{font-size:14px}
label,legend{font-weight:700;display:block}.f{width:100%;min-height:46px;margin-top:4px;padding:9px 12px;border:1.5px solid var(--line);border-radius:8px;background:var(--bg);font-weight:400}
.tick{display:inline-flex;gap:8px;align-items:center;min-height:44px;font-weight:600;margin-right:14px}.tick input{width:20px;height:20px;accent-color:#00857a}
.two{display:grid;grid-template-columns:repeat(2,minmax(0,1fr));gap:12px}
.empty{background:var(--soft);border-radius:12px;padding:28px 22px;display:grid;gap:12px;justify-items:start}
@media (prefers-reduced-motion:reduce){*,*::before,*::after{animation:none!important;transition:none!important}}
</style></head><body>

<style>
header{background:var(--asph);color:#fff}header .w{display:flex;flex-wrap:wrap;align-items:center;justify-content:space-between;gap:0 24px}
header b{font-size:18px;font-weight:800;padding:12px 0}nav{display:flex;overflow-x:auto;gap:4px}
nav a{flex:none;color:#fff;text-decoration:none;font-weight:600;padding:13px 10px 9px;border-bottom:4px solid transparent}nav a[aria-current]{border-color:var(--tq)}
</style>
<header><div class="w"><b>Workshop finder</b><nav aria-label="Main"><a href="#find">Find</a><a href="#prices">Prices</a><a href="#requests" id="nr">Requests</a><a href="#garage">My garage</a><a href="#desk" id="nd">Workshop desk</a></nav></div></header>

<main id="v-find">
<style>
.hero{background:linear-gradient(#ff6f3c,#ffa36b 88%);color:#211f27;overflow:hidden}
.hero .w{display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1.25fr);column-gap:36px}
.hero h1{font-size:clamp(34px,5vw,52px);line-height:1.05;padding-top:34px;grid-column:1/-1;max-width:15em}
.hero form{background:var(--asph);color:#fff;border-radius:14px;padding:20px;margin:22px 0 30px;display:grid;gap:14px;position:relative;z-index:1}
.hero .f{background:#fff;color:#211f27;border-color:#fff}.hero svg{width:100%;align-self:end;overflow:visible;display:block}
.hero .b{min-height:52px;font-size:17px}.hero .b.q{color:#fff;border-color:#8b8594}
@media(max-width:700px){.hero .w{display:flex;flex-direction:column}.hero h1{padding-top:24px}.hero svg{order:1;margin-top:-6px}.hero form{order:2;margin:0 calc(-1*max(16px,4vw));border-radius:0;padding:20px max(16px,4vw) 26px}}
</style>
<section class="hero"><div class="w">
<h1>Find a car workshop, or call a mechanic to you</h1>
<form id="quick">
<div class="two"><label>State<select class="f" id="state"></select></label><label>Town<select class="f" id="area"></select></label></div>
<label>What do you need?<select class="f" id="need"></select></label>
<button class="b go">Get a mechanic to me</button><button class="b q" type="button" id="see">See all workshops</button>
<p class="s">Hurt or in danger? Call 999 first.</p></form>
<svg viewBox="0 0 640 400" role="img" aria-label="A turquoise tow truck carrying a white car along a highway at dusk, with the Kuala Lumpur skyline behind">
<circle cx="452" cy="170" r="88" fill="#ffd9a8"/>
<g fill="#ef7a4c"><path d="M-700 400V262h70v-40h60v60h90v-50h50v40h80v-70h44v60h70v-34h60v50h70v-60h48v70h90v-46h60v60h500v-70h60v40h80v-60h50v70h90v-40h70v60h500V400z"/></g>
<g fill="#d95a35"><path d="M246 400V150l6-22 4-50 4 50 6 22V400zM296 400V150l6-22 4-50 4 50 6 22V400z"/><path d="M262 218h38v9h-38z"/><path d="M118 400V170h9V400zM106 150q16-16 33 0l-4 22h-25zM121 98h3v46h-3z"/><path d="M340 400V214h54V400zM170 400V240h52V400zM520 400V226h48V400zM584 400V260h70V400z"/></g>
<path d="M-900 330q300-60 560-14t520-10 520 6 700-20V420H-900z" fill="#8f3a34"/>
<path d="M-900 336H1700V460H-900z" fill="#26232d"/><path d="M-900 336H1700v6H-900z" fill="#57515f"/>
<path d="M-900 384H1700" stroke="#ffe3cf" stroke-width="5" stroke-dasharray="52 40"/>
<path d="M50 352h520l-20 12H70z" fill="#17151c"/>
<!-- truck -->
<path d="M66 292h372v26H66z" fill="#0c8f86"/><path d="M52 284h300v12H52z" fill="#fff"/><path d="M52 284h300v4H52z" fill="#c9c3cc"/>
<path d="M366 318V206q0-12 12-12h84q12 0 19 11l31 51 50 13q14 4 14 18v31z" fill="#19cfc0"/>
<path d="M366 292h210v26H366z" fill="#0fa79b"/>
<path d="M418 210h42q6 0 9 5l24 41h-75z" fill="#23394a"/><path d="M428 212h16l-20 40h-6v-20z" fill="#5f8ea0"/><path d="M380 210h28v46h-28z" fill="#23394a"/>
<path d="M412 204v106" stroke="#0c8f86" stroke-width="3"/><path d="M418 270h16" stroke="#0c6f69" stroke-width="5" stroke-linecap="round"/>
<path d="M558 276h18v13h-22z" fill="#fff3c9"/><path d="M400 182h40v12h-40z" fill="#fff"/><path d="M400 182h18v12h-18z" fill="#ffcf4a"/>
<path d="M352 196h10v90h-10z" fill="#26232d"/>
<!-- car on bed -->
<path d="M74 262q-2-28 26-32l34-6q24-34 56-34h40q32 0 56 36l28 7q20 6 20 26v9H74z" fill="#fff"/><path d="M74 248h260v20H74z" fill="#e6d9d6"/>
<path d="M146 225q20-24 46-24h12v24zM214 201h18q22 0 38 24h-56z" fill="#34303c"/><path d="M158 223l18-15h13l-17 15z" fill="#857d8d"/>
<path d="M209 225v36" stroke="#d2c4c2" stroke-width="2"/><path d="M75 242h13v10H74zM322 238h11l2 12h-15z" fill="#e23b2e"/>
<g fill="#17151c"><circle cx="122" cy="264" r="22"/><circle cx="282" cy="264" r="22"/><circle cx="138" cy="326" r="29"/><circle cx="208" cy="326" r="29"/><circle cx="486" cy="326" r="31"/></g>
<g fill="#cfc7cf"><circle cx="122" cy="264" r="10"/><circle cx="282" cy="264" r="10"/><circle cx="138" cy="326" r="13"/><circle cx="208" cy="326" r="13"/><circle cx="486" cy="326" r="14"/></g>
</svg></div></section>
<style>
.bar{display:grid;grid-template-columns:minmax(0,2fr) minmax(0,1fr) minmax(0,1fr);gap:10px;margin:18px 0 4px}.bar .f{margin:0}@media(max-width:600px){.bar{grid-template-columns:repeat(2,minmax(0,1fr))}.bar input{grid-column:1/-1}}
.list{display:grid;grid-template-columns:repeat(auto-fill,minmax(min(100%,330px),1fr));gap:0 40px}
.shop{border-top:2px solid var(--line);padding:18px 0 20px;display:flex;flex-direction:column;gap:7px}.shop .t{display:flex;justify-content:space-between;gap:14px}.shop .km{flex:none;font-size:22px;font-weight:800;white-space:nowrap;line-height:1}
.shop .r{margin-top:auto;padding-top:6px}.on{color:var(--ok);font-weight:700}.off{color:var(--act);font-weight:700}.tag{background:var(--tq);color:#1c1a22;font-weight:700;font-size:14px;border-radius:5px;padding:2px 8px}
</style>
<section class="w sec" id="results"><h2 id="count" tabindex="-1">Workshops</h2>
<p class="lead">Listing details come from Google Maps on 25 December 2026. These workshops haven’t joined this site, so call or message to confirm before you drive there. Hours can differ on public holidays.</p>
<div class="bar"><input class="f" id="q" type="search" placeholder="Search all of Malaysia" aria-label="Search workshops"><select class="f" id="dist" aria-label="Distance"><option value="25">Within 25 km</option><option value="50" selected>Within 50 km</option><option value="100">Within 100 km</option><option value="9999">Any distance</option></select><select class="f" id="sort" aria-label="Sort by"><option value="km">Nearest first</option><option value="name">Name A to Z</option></select></div>
<div><label class="tick"><input type="checkbox" id="fopen">Open now</label><label class="tick"><input type="checkbox" id="fmob">Comes to you</label><label class="tick"><input type="checkbox" id="fsun">Open Sunday</label></div>
<div class="list" id="list"></div><p style="margin-top:12px"><button class="b" id="more">Show more workshops</button></p><p class="empty" style="margin-top:20px"><span>This list is a selection, not every workshop in the country.</span><a class="b" id="gm" target="_blank" rel="noopener">Search Google Maps</a></p></section>
</main>

<main id="v-prices" hidden>
<style>
.est{display:grid;grid-template-columns:minmax(0,2fr) minmax(0,1fr);gap:28px 44px;margin-top:24px;align-items:start}
.job{display:grid;grid-template-columns:26px minmax(0,1.2fr) minmax(0,1.5fr) 112px;gap:12px;align-items:center;border-top:1.5px solid var(--line);padding:11px 0;font-weight:600}.job input{width:20px;height:20px;accent-color:#00857a}
.trk{height:14px;background:var(--soft);border-radius:3px;position:relative}.trk i{position:absolute;inset-block:0;background:var(--or);border-radius:3px}.job span:last-child{text-align:right;white-space:nowrap}
.sum{background:var(--or);color:#211f27;border-radius:14px;padding:22px}.sum b{display:block;font-size:36px;font-weight:800;line-height:1.1;margin:4px 0 8px}.sum .b{margin-top:14px;width:100%}
@media(max-width:760px){.est{grid-template-columns:minmax(0,1fr)}.sum{order:-1}.job{grid-template-columns:26px minmax(0,1fr) auto}.job .trk{grid-column:2/-1;grid-row:2}}
</style>
<div class="w sec"><h2>What should it cost?</h2><p class="lead">Tick the jobs you need to get a rough total in ringgit. These are published 2026 price ranges, not quotes, and your model and parts brand will move them. Most come from KL and Selangor, so expect some difference in other states.</p>
<div class="est"><div><label style="max-width:340px;margin-bottom:16px">Your car<select class="f" id="size"><option value="0">Small (Myvi, Axia)</option><option value="1">Medium (Vios, City)</option><option value="2">SUV</option></select></label><div id="jobs"></div>
<p class="s m" style="margin-top:14px">Sources: <a href="https://bengkelbergerak.my/en/blog/pomen-datang-rumah-kl" target="_blank" rel="noopener">BengkelBergerak.my</a> for battery, brake pads and air-con cleaning; its <a href="https://bengkelbergerak.my/en/blog/panduan-servis-kereta-pertama" target="_blank" rel="noopener">service guide</a> for gas, compressor and major service (Perodua at 40,000 km); <a href="https://www.hertzmalaysia.com/en/blog/essential-car-maintenance-guide/" target="_blank" rel="noopener">Hertz Malaysia</a> for the full brake and yearly air-con service. Only the battery price changes with car size.</p></div>
<aside class="sum" aria-live="polite"><span id="sn"></span><b id="st"></b><span id="sd"></span><button class="b" id="sgo" style="border-color:#211f27;color:#211f27">Find workshops for this</button></aside></div></div></main>

<main id="v-requests" hidden>
<style>
.rq{border-top:2px solid var(--line);padding:22px 0;display:grid;grid-template-columns:minmax(0,1fr) minmax(0,1.2fr);gap:14px 36px}.rq .st{background:var(--asph);color:#fff;border-radius:12px;padding:18px 20px;align-self:start}.rq .st b{font-size:27px;font-weight:800;line-height:1.1;display:block}
.steps{display:flex;gap:4px;list-style:none;margin:14px 0 0;padding:0;font-size:13px;line-height:1.2}.steps li{flex:1;border-top:7px solid #5b5566;padding-top:6px;color:#cbc4ce}.steps .d{border-color:var(--tq);color:#fff}
.rq .i{display:grid;gap:7px;align-content:start}.quote{background:var(--soft);border-radius:8px;padding:12px 14px}
@media(max-width:700px){.rq{grid-template-columns:minmax(0,1fr)}}
</style>
<div class="w sec"><h2>Your requests</h2><p class="lead" id="rnote"></p><div id="reqs" style="margin-top:20px"></div></div></main>

<main id="v-garage" hidden>
<style>
.veh{border-top:2px solid var(--line);padding:22px 0}.veh .t{display:flex;flex-wrap:wrap;gap:10px 18px;justify-content:space-between;align-items:center}.pl{display:inline-block;background:#17151c;color:#fff;border:2px solid #8b8594;border-radius:5px;padding:5px 12px 2px;font-weight:800;font-size:20px;letter-spacing:.04em}
.h{display:grid;grid-template-columns:110px minmax(0,1fr) auto;gap:4px 16px;padding:11px 0;border-top:1px solid var(--line)}.h button{border:0;background:none;color:var(--act);min-height:32px;padding:0;font-weight:600}
@media(max-width:560px){.h{grid-template-columns:minmax(0,1fr) auto}.h>:first-child{grid-column:1/-1}}
</style>
<div class="w sec"><div class="r" style="justify-content:space-between"><h2>My garage</h2><button class="b" id="addv">Add a vehicle</button></div><p class="lead">Keep each car’s service record and see when the next one is due. Only you can see this page.</p><div id="gar" style="margin-top:20px"></div></div></main>

<main id="v-desk" hidden><div class="w sec"><div class="r" style="justify-content:space-between"><h2>Workshop desk</h2><button class="b" id="adds" hidden>Add a workshop</button></div><p class="lead" id="dnote"></p>
<label id="lfor" style="max-width:420px;margin-top:16px" hidden>Show jobs for<select class="f" id="dfor"></select></label><div id="dlist" style="margin-top:20px"></div></div></main>

<footer style="background:var(--asph);color:#e9e3ea;padding:30px 0 40px"><div class="w s" style="display:grid;gap:8px"><b style="font-size:18px">Workshop finder</b><p>An independent directory for Malaysia. It isn’t affiliated with any workshop listed, and distances are straight-line estimates from the middle of your town.</p></div></footer>

<style>
dialog{width:min(580px,100%);max-width:100%;max-height:92dvh;margin:auto auto 0;border:0;border-radius:16px 16px 0 0;background:var(--bg);color:var(--ink);padding:22px max(16px,3vw) 26px;overflow:auto}dialog::backdrop{background:#121016c0}@media(min-width:640px){dialog{margin:auto;border-radius:16px}}
dialog form{display:grid;gap:14px}.hd{display:flex;justify-content:space-between;gap:12px;align-items:start}.hd h3{font-size:24px}.err{color:var(--act);font-weight:700}
#toast{position:fixed;inset:auto 16px 18px;max-width:480px;margin:auto;background:#17151c;color:#fff;border:1.5px solid #8b8594;border-radius:10px;padding:13px 16px;font-weight:600;z-index:3}
</style>
<dialog id="d-req" aria-labelledby="rt"><form id="f-req" novalidate><div class="hd"><div><h3 id="rt">Request help</h3><p class="m" id="rs"></p></div><button type="button" class="b q" data-x>Close</button></div>
<div class="two"><label>How?<select class="f" id="r-mode"></select></label><label>Problem<select class="f" id="r-prob"></select></label></div>
<label id="l-loc">Where exactly is the car?<input class="f" id="r-loc" maxlength="200" placeholder="Road, landmark or map link"></label>
<label id="l-when">Preferred date and time<input class="f" id="r-when" type="datetime-local"></label>
<label>Car model and plate<input class="f" id="r-car" maxlength="60" list="cars" placeholder="Myvi, ABC 1234"></label><datalist id="cars"></datalist>
<div class="two"><label>Your name<input class="f" id="r-name" autocomplete="name" maxlength="60"></label><label>Phone<input class="f" id="r-tel" type="tel" autocomplete="tel" maxlength="20"></label></div>
<label>Notes, if any<textarea class="f" id="r-note" rows="2" maxlength="300"></textarea></label>
<p class="s m">Workshop staff who use this site’s desk can see these details.</p><p class="err" id="r-err" role="alert"></p><button class="b go">Create request</button></form></dialog>

<dialog id="d-ans" aria-labelledby="at"><form id="f-ans" novalidate><div class="hd"><h3 id="at">Accept job</h3><button type="button" class="b q" data-x>Close</button></div>
<div class="two"><label>Mechanic’s name<input class="f" id="a-mech" maxlength="60"></label><label id="l-eta">Minutes to arrive<input class="f" id="a-eta" type="number" min="5" max="600" value="45"></label></div>
<label>Quote in RM, if you have one<input class="f" id="a-quote" type="number" min="0" max="100000" inputmode="decimal"></label><label>Message to the driver<textarea class="f" id="a-msg" rows="2" maxlength="300"></textarea></label><p class="err" id="a-err" role="alert"></p><button class="b go">Accept job</button></form></dialog>

<dialog id="d-veh" aria-labelledby="vt"><form id="f-veh" novalidate><div class="hd"><h3 id="vt">Add a vehicle</h3><button type="button" class="b q" data-x>Close</button></div>
<div class="two"><label>Model<input class="f" id="v-model" maxlength="40" placeholder="Perodua Myvi"></label><label>Number plate<input class="f" id="v-plate" maxlength="14" placeholder="ABC 1234"></label></div><p class="err" id="v-err" role="alert"></p><button class="b go">Save vehicle</button></form></dialog>

<dialog id="d-his" aria-labelledby="ht"><form id="f-his" novalidate><div class="hd"><h3 id="ht">Add a service record</h3><button type="button" class="b q" data-x>Close</button></div>
<label>Work done<input class="f" id="h-work" maxlength="120" placeholder="Engine oil and filter"></label><div class="two"><label>Date<input class="f" id="h-date" type="date"></label><label>Cost in RM<input class="f" id="h-cost" type="number" min="0" inputmode="decimal"></label><label>Mileage in km<input class="f" id="h-km" type="number" min="0"></label><label>Next service due<input class="f" id="h-next" type="date"></label></div><label>Workshop<input class="f" id="h-shop" maxlength="80"></label><p class="err" id="h-err" role="alert"></p><button class="b go">Save record</button></form></dialog>

<dialog id="d-shop" aria-labelledby="sht"><form id="f-shop" novalidate><div class="hd"><h3 id="sht">Add a workshop</h3><button type="button" class="b q" data-x>Close</button></div>
<label>Name<input class="f" id="s-name" maxlength="80"></label><div class="two"><label>Area<select class="f" id="s-area"></select></label><label>Phone<input class="f" id="s-tel" type="tel" maxlength="20"></label></div><label>Address<input class="f" id="s-addr" maxlength="160"></label>
<div class="two"><label>Opens<input class="f" id="s-from" type="time" value="09:00"></label><label>Closes<input class="f" id="s-to" type="time" value="18:00"></label></div>
<div><label class="tick"><input type="checkbox" id="s-all">24 hours</label><label class="tick"><input type="checkbox" id="s-sun">Open Sunday</label><label class="tick"><input type="checkbox" id="s-mob">Sends a mechanic</label><label class="tick"><input type="checkbox" id="s-tow">Has a tow truck</label></div>
<fieldset style="border:0;padding:0;margin:0"><legend>Services</legend><div id="s-svc"></div></fieldset><p class="err" id="s-err" role="alert"></p><button class="b go">Save workshop</button></form></dialog>
<div id="toast" role="status" hidden></div>

<script>
{
const $=i=>document.getElementById(i),esc=s=>String(s??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';');
const SVC={sv:'Service and oil',ty:'Tyres',ba:'Battery',br:'Brakes',ac:'Air-con',en:'Engine',ge:'Gearbox',su:'Suspension',el:'Electrical',bo:'Accident and paint',to:'Towing'};
/* state | town lat lng; ... (town centres, approximate) */
const TOWNS=`Johor|Ayer Hitam 1.916 103.18;Batu Pahat 1.855 102.933;Bukit Gambir 2.183 102.65;Desaru 1.55 104.26;Gelang Patah 1.448 103.59;Iskandar Puteri 1.42 103.64;Johor Bahru 1.492 103.741;Kluang 2.03 103.319;Kota Tinggi 1.738 103.9;Kulai 1.656 103.603;Labis 2.383 103.017;Masai 1.49 103.88;Mersing 2.431 103.84;Muar 2.044 102.569;Pasir Gudang 1.47 103.903;Pekan Nanas 1.51 103.514;Pengerang 1.38 104.1;Pontian 1.487 103.39;Segamat 2.515 102.816;Senai 1.6 103.645;Simpang Renggam 1.827 103.308;Skudai 1.537 103.658;Tangkak 2.267 102.545;Yong Peng 2.013 103.066
Kedah|Alor Setar 6.121 100.368;Baling 5.676 100.917;Bandar Baharu 5.13 100.5;Bukit Kayu Hitam 6.51 100.42;Changlun 6.43 100.43;Gurun 5.817 100.474;Jitra 6.268 100.421;Kuah 6.32 99.85;Kuala Kedah 6.107 100.3;Kuala Nerang 6.254 100.606;Kulim 5.365 100.561;Langkawi 6.35 99.8;Lunas 5.42 100.54;Pendang 5.99 100.475;Pokok Sena 6.17 100.52;Sik 5.814 100.742;Sungai Petani 5.647 100.488;Yan 5.8 100.375
Kelantan|Bachok 6.05 102.4;Dabong 5.38 102.01;Gua Musang 4.884 101.968;Jeli 5.7 101.84;Kota Bharu 6.125 102.238;Kuala Krai 5.531 102.2;Machang 5.765 102.215;Pasir Mas 6.05 102.14;Pasir Puteh 5.833 102.4;Rantau Panjang 6.02 101.975;Tanah Merah 5.808 102.147;Tumpat 6.198 102.17
Kuala Lumpur|Bangsar 3.129 101.671;Bukit Jalil 3.058 101.69;Cheras 3.1 101.74;Kepong 3.21 101.635;Kuala Lumpur centre 3.148 101.695;Setapak 3.2 101.718;Sri Petaling 3.07 101.69;Wangsa Maju 3.205 101.737
Labuan|Labuan 5.283 115.241
Melaka|Alor Gajah 2.38 102.21;Ayer Keroh 2.27 102.285;Jasin 2.31 102.43;Masjid Tanah 2.35 102.11;Melaka City 2.196 102.25;Merlimau 2.145 102.43
Negeri Sembilan|Bahau 2.807 102.405;Gemas 2.583 102.61;Jelebu 2.94 102.06;Kuala Pilah 2.739 102.249;Mantin 2.82 101.9;Nilai 2.817 101.797;Port Dickson 2.522 101.796;Rembau 2.59 102.09;Seremban 2.726 101.938;Tampin 2.47 102.23
Pahang|Bentong 3.523 101.908;Bera 3.27 102.45;Brinchang 4.49 101.387;Cameron Highlands 4.47 101.38;Genting Highlands 3.424 101.794;Jerantut 3.936 102.363;Kuala Lipis 4.184 102.054;Kuala Rompin 2.8 103.48;Kuantan 3.808 103.326;Maran 3.585 102.775;Mentakab 3.485 102.35;Muadzam Shah 3.06 103.08;Pekan 3.49 103.39;Raub 3.79 101.857;Temerloh 3.45 102.417;Triang 3.245 102.415
Penang|Balik Pulau 5.35 100.235;Batu Ferringhi 5.47 100.25;Bayan Lepas 5.295 100.26;Bukit Mertajam 5.363 100.467;Butterworth 5.399 100.364;George Town 5.414 100.329;Kepala Batas 5.517 100.426;Nibong Tebal 5.166 100.478;Simpang Ampat 5.283 100.477
Perak|Bagan Serai 5.01 100.535;Batu Gajah 4.469 101.041;Bidor 4.11 101.285;Gerik 5.43 101.13;Gopeng 4.47 101.165;Ipoh 4.597 101.09;Kampar 4.306 101.154;Kuala Kangsar 4.773 100.94;Lenggong 5.108 100.967;Lumut 4.232 100.63;Manjung 4.21 100.67;Pangkor 4.22 100.56;Parit Buntar 5.127 100.493;Seri Iskandar 4.36 100.97;Sitiawan 4.217 100.697;Sungai Siput 4.82 101.07;Taiping 4.85 100.74;Tanjung Malim 3.68 101.52;Tapah 4.2 101.26;Teluk Intan 4.022 101.021
Perlis|Arau 6.43 100.27;Kaki Bukit 6.645 100.21;Kangar 6.441 100.198;Kuala Perlis 6.4 100.13;Padang Besar 6.66 100.32
Putrajaya|Putrajaya 2.926 101.696
Sabah|Beaufort 5.347 115.745;Beluran 5.89 117.55;Keningau 5.338 116.16;Kota Belud 6.351 116.431;Kota Kinabalu 5.98 116.074;Kota Marudu 6.49 116.74;Kudat 6.883 116.847;Kunak 4.69 118.25;Lahad Datu 5.027 118.327;Papar 5.733 115.932;Penampang 5.917 116.11;Putatan 5.9 116.05;Ranau 5.953 116.664;Sandakan 5.84 118.118;Semporna 4.482 118.611;Sipitang 5.08 115.55;Tambunan 5.67 116.365;Tawau 4.245 117.891;Telupid 5.63 117.13;Tenom 5.13 115.95;Tuaran 6.178 116.231
Sarawak|Bau 1.417 110.155;Betong 1.41 111.53;Bintulu 3.171 113.042;Kapit 2.017 112.935;Kota Samarahan 1.46 110.49;Kuching 1.558 110.345;Lawas 4.856 115.405;Limbang 4.75 115.008;Lundu 1.67 109.85;Marudi 4.18 114.32;Miri 4.4 113.991;Mukah 2.9 112.09;Saratok 1.74 111.34;Sarikei 2.128 111.52;Serian 1.167 110.567;Sibu 2.29 111.83;Sri Aman 1.24 111.463
Selangor|Ampang 3.15 101.76;Bangi 2.93 101.77;Banting 2.813 101.502;Batang Kali 3.47 101.64;Cyberjaya 2.922 101.655;Damansara 3.156 101.6;Gombak 3.25 101.71;Hulu Langat 3.11 101.82;Kajang 2.993 101.787;Klang 3.045 101.446;Kuala Kubu Bharu 3.566 101.655;Kuala Selangor 3.34 101.25;Petaling Jaya 3.107 101.607;Port Klang 3.0 101.39;Puchong 3.025 101.617;Rawang 3.321 101.577;Sabak Bernam 3.77 100.985;Sekinchan 3.505 101.1;Selayang 3.24 101.65;Semenyih 2.95 101.845;Sepang 2.69 101.75;Serdang 3.02 101.71;Shah Alam 3.073 101.518;Subang Jaya 3.049 101.585;Sungai Buloh 3.206 101.58;Tanjung Karang 3.42 101.18
Terengganu|Ajil 5.09 103.08;Chukai 4.233 103.42;Dungun 4.756 103.42;Jerteh 5.74 102.49;Kerteh 4.51 103.45;Kuala Berang 5.07 103.01;Kuala Besut 5.83 102.555;Kuala Terengganu 5.33 103.14;Marang 5.205 103.205;Paka 4.64 103.44;Setiu 5.52 102.74`;
const AREAS={},STATES={};for(const l of TOWNS.split('\n')){const [st,ts]=l.split('|');STATES[st]=ts.split(';').map(t=>{const m=t.match(/^(.+) ([\d.]+) ([\d.]+)$/);AREAS[m[1]]=[+m[2],+m[3],st];return m[1]})}
const ISLE={Langkawi:1,Kuah:1,Labuan:2,Pangkor:3};
/* name | area | address | phone | hours: Mon-Fri;Sat;Sun[;Fri][;Mon], - closed | services | lat | lng | Google Maps id | m comes to you, t tows */
const LIST=`Phantom Auto Werkstatt|Petaling Jaya|27 & 29, Jalan PJS 1/28, Taman Petaling Utama|012-611 9162|08:30-19:00;08:30-19:00;-|sv|3.0809|101.6455|4036975479355579860||Mainly continental cars
K8 Auto Garage @ PJCC|Petaling Jaya|80, Jalan PJS 5/30, Pusat Dagangan PJ Selatan|011-5973 9168|10:00-19:30;10:00-19:30;10:30-19:00|sv,ac,en|3.0788|101.6243|880847825975804074||Audi, VW, BMW, Mercedes, Mazda, Toyota, Honda, Proton, Perodua and more
DTOX Car Service PJ Seksyen 8|Petaling Jaya|2, Lorong 8/1d, Seksyen 8|018-628 3869|08:30-18:30;08:30-18:30;09:30-17:30|sv,ty,ba,br|3.1000|101.6419|15584996582553497101||
Yew Yee Auto Mechanics|Petaling Jaya|29, Jalan SS 25/41, Taman Mayang|03-7806 2827|09:00-19:00;09:00-19:00;10:30-14:00|sv|3.1108|101.5954|4791378314327366120||
Manja Auto Car Care|Petaling Jaya|40, Jalan PJS 3/46, Taman Sri Manja|017-282 1518|09:30-20:00;09:30-20:00;10:00-16:00|sv,br,el|3.0741|101.6487|2675069591949742501||Cars and light commercial vehicles
KH Auto Service Centre|Petaling Jaya|5A, Jalan PJS 1/48, Taman Petaling Utama|012-659 0760|09:00-18:00;09:00-18:00;-|sv,en,ge,su,el|3.0795|101.6495|18416289631711090352||
Speed Auto Car Care Service|Damansara|53-G, Jalan PJU 5/20E, The Strand, Kota Damansara|012-661 1599|08:30-19:30;08:30-19:30;-|sv|3.1561|101.5952|4433268648476994136||
T&C Advanced Auto Workshop|Damansara|23, Jalan Teknologi 3/6B, Kota Damansara|03-6143 7979|09:00-19:00;09:00-19:00;-|sv,en|3.1564|101.5705|2367198566621664862||
Leon Chang Auto Service Centre|Petaling Jaya|133, Jalan SS9A/1, Sungai Way|016-853 3298|09:30-20:00;09:30-20:00;-|sv,br,el|3.0909|101.6206|17675899450679783585||
CG Auto Service|Damansara|19, Jalan PJU 10/5, Damansara Damai|016-522 6901|09:30-18:30;09:30-18:30;-|sv,ty,ac,en,ge|3.1858|101.5979|4196649363269927498||Proton gearboxes and engines
Mun Thoong Car Services (Toyo Tires)|Bangsar|20, Persiaran Ara Kiri, Bangsar|03-2201 9024|08:30-19:00;08:30-19:00;-|sv,ty,ac,en,ge,su|3.1278|101.6699|12478722626966812414||Continental and Japanese cars
YF Auto Care Services|Puchong|18 & 20G, Jalan Seri Jati 1, off Jalan Puchong, KL|03-7772 7922|09:00-19:00;09:00-19:00;10:00-16:00|sv,ty,ba,su,ge|3.0768|101.6630|11798348987195698185||
Dr Car Specialist|Setapak|15, Jalan 8/23A, Taman Danau Kota|016-263 1887|09:00-18:30;09:00-18:30;10:00-18:00|sv,en,ge,bo|3.1985|101.7196|18064827724737919380||Windscreens and insurance claims
SW Auto Services|Setapak|33, Jalan 3/23B, Taman Danau Kota|017-611 9353|09:00-19:00;09:00-19:00;09:00-15:00|sv|3.2081|101.7186|15106558412989051496||
J & M Auto Garage|Kuala Lumpur centre|28, Jalan Riang Ria 8, Taman Gembira|017-318 2468|09:30-19:00;09:30-19:00;-|sv,ba,ac,su|3.0822|101.6893|6558896193899365506||
MyMechanic (Honk)|Kuala Lumpur centre|L-2-8, Plaza Damas, Sri Hartamas|010-227 7549|24|sv,ty,ba,br,to|3.1628|101.6565|17953678457378237654|mt|Appointment needed for workshop visits
Sing Loong Auto Service|Cheras|35, Jalan Jejaka 2, Maluri|019-338 6615|08:30-19:00;08:30-19:00;-|sv|3.1269|101.7303|12025343135114071789||
Premium Autocare|Cheras|2, Jalan 5/92B, Taman Kobena|019-877 7701|09:00-23:00;09:00-23:00;09:00-23:00|sv,ac,en,ge,su|3.1166|101.7297|9182743382473227465||
Eurozone Automobile|Kepong|16, Jalan Segambut Pusat, Segambut|03-6250 8868|09:00-18:00;09:00-18:00;-|bo,to|3.1888|101.6783|4664277389598832989|t|Accident repair and insurance claims
W. F. Auto (Castrol Auto Service)|Kuala Lumpur centre|42, Jalan Mega Mendung, Taman United|017-449 1506|09:30-19:00;09:30-19:00;-|sv,ty,ba,br,ac,en,ge,su|3.0832|101.6734|8882102603831487404||
Roadside Mechanic Services 24Hours|Cyberjaya|Petronas station, Cyberjaya|010-518 7201|24|sv,br,en|2.9174|101.6524|8571448587915078235|m|Mobile mechanic
R7 Auto Assist Services|Subang Jaya|Lot 58, 19/6C, Ultramine Industrial Park|017-850 7677|24|ba,to|3.0480|101.5941|5876595398441275405|mt|Jump starts, batteries and towing
Kin Tatt Auto Service|Sungai Buloh|Jalan Perkhidmatan U19, Kampung Baru Sungai Buloh|012-317 5922|24|sv,ba,en,to|3.1989|101.5698|4292746382856586749|mt|Outside normal hours, breakdowns only
MyMechanic Towing, Klang|Klang|27, Taman Sentosa|010-227 7549|24|sv,ty,ba,br,to|2.9976|101.4754|13058107036864966100|mt|
Zafran Auto Services (Bosch)|Shah Alam|19, Jalan Nelayan 19/A, Seksyen 19|019-932 5025|09:30-18:30;09:30-18:00;-|sv,br,en,ge|3.0487|101.5348|15556406948858130698||
TMK Shah Alam|Shah Alam|15 & 17, Persiaran Jubli Perak, Seksyen 20|016-208 3071|10:00-19:00;10:00-19:00;10:00-17:00|sv,ty,su|3.0515|101.5399|11203366862427181110||
Mechaniq Auto|Shah Alam|12, Jalan 24/36, Seksyen 24|010-220 0483|09:30-18:30;09:30-18:30;-|en,su,el|3.0436|101.5138|2052836980401286013||
Petronas AutoExpert @ Autohaus|Shah Alam|43, Jalan 15/23, Tiong Nam Industrial Park, Seksyen 15|011-1148 5141|09:00-18:00;09:00-18:00;-|sv,ty,br,ac,en|3.0630|101.5424|18127912921741771233||
Petronas AutoExpert @ MAE Garage|Shah Alam|33, Jalan TP 7/7, Taman Perindustrian UEP|013-255 7846|09:30-18:00;09:30-18:30;-;09:30-12:30,14:30-18:30|sv,ac,ge,su|3.0452|101.5538|11051754757717423683||Perodua, Proton, Honda, Toyota and Nissan gearboxes
Justicia Auto Workshop|Shah Alam|Lot 1280, Batu 8, Jalan Bukit Kemuning|017-312 8808|09:00-19:00;09:00-19:00;-|sv,ty,bo|3.0164|101.5304|17354596732124252964||
Alam Megah Auto Services|Shah Alam|24G, Jalan Kota Raja M 27/M, Seksyen 27|012-331 9950|09:00-18:30;09:00-18:30;-|sv,en|3.0129|101.5641|11916610414602419351||
CHP Auto Service|Shah Alam|24G, Jalan Sungai Burung AB 32/AB, Bukit Rimau|016-940 8080|09:00-19:00;09:00-19:00;10:00-15:00|sv,ac,en,el|2.9993|101.5251|2513978265572982305||Proton specialist, all brands welcome
Kin Auto Service Workshop|Shah Alam|5 & 7, Jalan Badminton 13/29, Seksyen 13|016-211 3185|09:00-19:00;09:00-19:00;-|sv,br|3.0879|101.5461|12797818940357097734||
Pohleh Auto Workshop|Puchong|2, Jalan Utama 2/11, Puchong Utama|012-306 1957|09:00-19:00;09:00-19:00;-|sv,su,bo|2.9976|101.6095|4878420682119440959||Accident repair
Hup Sing Auto Tyres|Puchong|1, Jalan PU 7/3, Taman Puchong Utama|03-8060 2804|09:00-19:00;09:00-19:00;09:00-19:00|sv,ty,br,ac,en,ge|2.9925|101.6160|6333074788488110909||
Mr Car Speed Auto Service|Puchong|15, Jalan TK 1/11B, Taman Kinrara|017-258 9068|08:30-19:30;08:30-19:30;09:30-15:00|sv|3.0644|101.6486|6935777721880037659||
Astar Tire & Service Centre|Puchong|33, Jalan BP 7/2, Bandar Bukit Puchong|012-877 6638|09:00-19:00;09:00-18:00;-|sv,ty,ac,su|2.9841|101.6210|4848503742022832314||
Wan Hing Motorsports|Kajang|538, Jalan Tuanku Hishamuddin, Sungai Chua|016-332 7688|09:00-18:30;09:00-18:30;-|sv,ty,ba,en|2.9908|101.7741|15653403786519222816||Foton and Chana service centre
Tyreplus Racing Z Car Service|Kajang|2, Jalan SL 1/3, Bandar Sungai Long|010-235 7426|09:00-19:00;09:00-19:00;09:00-16:00|sv,ty|3.0410|101.7934|17704273821670316925||
Ikhwan Garage|Kajang|G-12A-GA, Jalan Prima Saujana 2/E|011-5501 5453|09:00-19:00;09:00-19:00;09:00-15:00|sv|3.0087|101.8041|16298746283283495263||
Petronas AutoExpert @ Garaj Zahri|Kajang|25, Jalan P4/4, Bandar Teknologi Kajang|018-265 9117|09:30-13:30,14:30-18:30;09:30-13:30,14:30-18:30;-|sv,su,bo|2.9641|101.8199|6437597055526619810||
FzyGarage|Kajang|1, Jalan Seksyen 3/7, Taman Kajang Utama|019-377 3600|10:00-19:00;10:00-19:00;10:00-19:00|ac,en,ge,su|2.9755|101.7998|16623391105710995415||
AS Auto Work|Ampang|5, Jalan Mewah 3, Ampang Mewah|018-279 0065|09:00-19:00;09:00-19:00;-|sv,en|3.1441|101.7612|12076360151130362654||
Abt Auto Car Care|Ampang|7G, Block 2, City Garden, Taman Nirwana|011-1050 0538|08:30-19:00;08:30-19:00;-|sv,ty,br,ac,su|3.1469|101.7508|3545403710768761283||
SA Service Centre|Ampang|PT8788D, Jalan LJ 2, Taman Industri Lembah Jaya|018-775 0604|09:00-19:00;09:00-19:00;-|sv,br,ac,su|3.1394|101.7836|9702892380856602690||
Win Le Auto Repair|Ampang|45 & 47, Jalan Wawasan 4/6, Bandar Baru Ampang|019-218 0671|08:30-18:00;08:30-18:00;08:30-17:00;;-|sv|3.1461|101.7636|11409399341524274467||
Quntum Automotive|Klang|48, Jalan Raya Barat|016-301 0500|10:00-18:30;10:00-18:30;-;10:00-12:30,14:30-18:30|sv,br,ac,en,ge,su|3.0401|101.4419|16989887854369542030||
Jee Kian Car Workshop|Klang|16, Lorong Keledang 9E, Meru|016-920 5856|09:00-19:00;09:00-19:00;09:00-19:00|bo|3.1197|101.4415|11693205153049228520||
GForce Garage|Klang|11, Jalan Astana 1B, Bandar Bukit Raja|014-365 7491|09:00-18:30;09:00-17:30;-|sv,ac,ge,su|3.0872|101.4540|9978851920486195003||Continental cars, book ahead
Victory Auto Repair|Klang|30219, Batu 5, Jalan Mat Yudin, off Jalan Johan Setia|010-210 1920|09:30-17:30;09:30-13:00;-|sv|2.9785|101.4983|13980682131945006218||
Humble Fix Auto Garage|Klang|Lot 1682, Jalan Musran, Kampung Rantau Panjang|018-393 9025|09:30-19:00;08:30-16:00;-|sv,ac,en,ge,el|3.0592|101.4144|1730854342079507548||
Rev Tuned Garage Workshop|Johor Bahru|3, Jalan Adda 3/1, Adda Heights|012-724 3657|09:00-18:00;09:00-18:00;09:00-18:00;-|sv,ac|1.5487|103.7437|6849048205972001313||
FJ Works Performance Workshop|Johor Bahru|37, Jalan Kempas 2/1, Tampoi|016-744 9615|09:00-19:00;09:00-19:00;-|sv,ac,en,su|1.5144|103.7332|9816443801338644924||Tuning and engine building
Wizard Auto Services|Johor Bahru|3, Jalan Kempas Lama 2/7, Kempas Lama|019-443 0885|09:00-12:30,13:30-18:00;09:00-15:00;-;09:00-12:30,14:30-18:00|sv|1.5577|103.7166|15219217321371046917||
KAR Auto Service Center|Skudai|10, Jalan Bestari 87, Mutiara Rini|011-1050 0094|10:00-18:00;10:00-18:00;10:00-18:00|sv,ac,en|1.4953|103.6171|9742506799965400727||Stays open until 20:00 Monday to Wednesday
Rocky Ottomobile Workshop|Johor Bahru|18, Jalan Kampung Maju Jaya, Kempas|012-649 7717|09:30-18:30;09:30-18:30;-|sv,br,su|1.5753|103.7208|1377359942331489037||Absorber specialist
Pomen Bergerak Kereta dan Lori|Johor Bahru|1, Jalan Permatang 1, Taman Desa Jaya|017-528 4335|24|sv|1.5565|103.8006|3998098388925576123|m|Mobile mechanic for cars and lorries
MyMechanic Johor Bahru|Johor Bahru|25-03, Jalan Kolam Air 1, Kampung Nong Chik|010-227 7549|24|sv,ty,ba,br,su,to|1.4695|103.7370|14069853782647574814|mt|Appointment needed for workshop visits
Hazim Towing Services|Iskandar Puteri|41, Jalan Bayu 3/5, Taman Nusa Bayu|017-767 1957|24|to|1.4813|103.5964|4757282236734392174|t|Motorcycles, cars and lorries
Amir Auto Garage|Batu Pahat|10, Jalan Tupai Terbang, Taman Sri Saga|014-352 5626|09:00-17:30;09:00-17:30;-|sv|1.8637|102.9665|13458399398430083130||
Hong Leong Auto|Batu Pahat|7 & 9, Jalan Kundang 13, Taman Bukit Pasir|012-761 9891|08:30-18:30;08:30-18:30;-|sv,bo|1.8677|102.9419|1949809445862890703||Windscreens and insurance claims
E Auto Service Centre|Batu Pahat|Jalan Mohd Salleh, Kampung Sateh|012-710 3061|09:00-19:00;09:00-19:00;-|sv|1.8489|102.9284|14511757671629576424||
Bengkel Servis dan Baikpulih Kereta (Mannol)|Muar|267, Batu 3, Jalan Bakri|011-1699 2696|09:00-18:00;09:00-18:00;-|sv,ba,ac,en,ge,su|2.0473|102.6063|3050705340087913481||
Bengkel Kereta SAG|Ayer Hitam|PK 36, Kampung Parit Kelantan|013-746 0588|09:30-18:30;-;-;;-|sv,ba,br,ac,su|2.0205|102.8120|16199695622340180024||
VG Auto Care Services|Kluang|8, Jalan Satria 1/2, Taman Titiwangsa|017-663 9819|09:00-18:30;09:00-18:30;-|sv,br|2.0033|103.3176|1473727935006811293||
J Star Auto Electrical Service|Kluang|23, Jalan Tasik Indah 1/1, Taman Tasik Indah|018-268 2336|24|ba,su,el|1.9992|103.2927|6419137212790999569||
Cheng Motor 3S Auto|Alor Setar|A150, Jalan Samarinda 1, Bandar Baru Mergong|016-410 8527|09:00-17:30;09:00-17:30;09:00-17:30;;-|sv,ge|6.1280|100.3343|8307796380492804644||Nissan specialist
38 Garage Autowork|Alor Setar|196, Kompleks Persiaran Sultan Abdul Hamid|019-391 0038|10:30-18:30;10:30-18:30;10:30-18:30;10:30-19:00|sv,ge,el|6.1116|100.3627|17996801418605092243||
Three S Auto Service|Alor Setar|20, Lorong Perak 18, Mergong|017-521 7574|09:00-18:00;09:00-18:00;09:00-18:00;-|sv|6.1373|100.3609|6763550340014096702||Appointment needed
Tuhu Car Care Mergong|Alor Setar|5, 6 & 7, Susuran Jingga, Kompleks Perniagaan Mergong|010-510 0288|09:00-18:00;09:00-18:00;09:00-18:00|sv,ty,br,su|6.1307|100.3432|3829312350355735290||
Towing Service Alor Setar|Alor Setar|Lorong Kampung Kuala Alor, Taman Jerai|012-461 3040|24|to|6.0942|100.3703|5496260470547113814|t|
Zii Hong Towing Service|Alor Setar|100Q, Lorong Perak 6, Seberang Jalan Putra|012-567 3280|24|to|6.1310|100.3544|13525176716776691672|t|
Dee Towing Services|Jitra|K103, Jalan Kampung Bukit Kechik|019-241 2727|24|to|6.3402|100.3995|3145614549814606602|t|Collects from the Thai border
Car Medic Auto Service|Sungai Petani|771, Jalan Bandar Mutiara 1/1, Bandar Mutiara|017-462 4042|09:30-18:30;09:30-18:30;09:30-18:30;;-|sv,br,ge,su|5.6330|100.5398|4899835138644816280||
Europro Performance|Sungai Petani|Lot 2075, Jalan Badlishah, Taman Tiong|017-759 7745|10:00-18:30;10:00-18:30;-|sv,ac,en|5.6465|100.4922|2994797268657090124||Continental and Asian cars
Azry Auto Center|Sungai Petani|147A, Jalan Masjid 1, Taman Pekan Baru|019-449 5224|09:30-18:30;09:30-17:00;09:30-18:30|sv,su|5.6401|100.4844|10408223655828475707||
One Smart Auto Service|Langkawi|50, Jalan Padang Matsirat, Kampung Perana|011-2716 5078|09:00-18:00;09:00-18:00;09:00-18:00;-|sv,su|6.3325|99.7547|7970925072057982885||
High Track Service Centre|Langkawi|Lot 74, Kampung Darat|013-712 1904|09:30-18:00;09:30-18:00;09:30-18:00;-|sv|6.3425|99.7394|12682393356356629046||
AAM Garage|Kota Bharu|Lot C4, Darul Naim Autocity, Pengkalan Chepa|011-1998 7716|10:00-18:30;10:00-18:30;10:00-18:30;-|sv,en,ge|6.1439|102.3055|2820861457488030717||Gearbox specialist
Kas AutoWorld Expert|Kota Bharu|1252 D&E, Jalan Long Yunus|011-3989 8362|08:30-17:30;08:30-17:30;08:30-17:30;-|sv,ty,ba,ac|6.1155|102.2558|16264867034775916817||
Euro Auto Sales & Service|Kota Bharu|Lot 1304 & 1305, Jalan Dato Lundang|016-939 9073|09:30-18:00;09:30-18:00;09:30-18:00;-|sv|6.1201|102.2704|5706141122481693331||Audi, BMW, Mercedes, VW and Alphard
Azam Auto Body Work & Service|Kota Bharu|Lot 1966A, Jalan Wakaf Stan, Kubang Kerian|011-5974 4567|09:30-18:00;09:30-18:00;09:30-18:00;09:30-16:30|sv,ac,en,ge|6.0901|102.2773|11797415558362181835||
Hilal Autocare|Kota Bharu|Lot 1210, Jalan Pintu Geng, Kampung Paloh|011-2965 0305|09:15-17:45;09:15-17:45;09:15-17:45;-|sv,ty|6.1028|102.2350|9040555964312203106||Also services 4x4s
Mie Towing Kota Bharu|Kota Bharu|Pt. 381, Perumahan Kota Jembal, Kubang Kerian|014-400 7887|24|to|6.1003|102.2772|575371627905729621|t|
GM Experts Service Centre|Gua Musang|1998, Jalan BB/6, Bandar Baru|012-990 1771|09:00-18:00;09:00-18:00;09:00-18:00;-|sv|4.8623|101.9568|12436611114524254888||
Bengkel Soon Lee (GM)|Gua Musang|18, behind SMK Tengku Indra Petra 1|019-568 6307|09:00-17:00;09:00-17:00;09:00-17:00|sv,su|4.8757|101.9654|10795672443197669681||
I&D Auto Car Service|Melaka City|222-2, KM4, Jalan Bakti, Kampung Solok Musai|014-261 0457|09:00-20:00;09:00-20:00;-|sv,su|2.2148|102.2692|14197113518886383100||
SHJ Motorsport|Melaka City|36, Jalan Kota Laksamana 3/14|012-722 0959|09:30-18:30;09:30-18:30;10:30-17:30|sv,ty,ba,ac|2.1960|102.2353|2987215311600355626||
Arie Auto Service Duyong|Melaka City|Plot B1, Jalan Taman IKS Duyong, Taman Desa Duyong|011-5509 8382|09:00-13:00,14:10-18:00;09:00-13:00,14:10-18:00;-;09:00-12:30,14:40-18:00|sv,ac,bo|2.2045|102.3007|9167294944196684681||
Y&B Garage|Melaka City|351J, Jalan Melor, Taman Peringgit Jaya|019-948 8611|09:30-18:00;09:30-18:00;-|sv,ac|2.2156|102.2543|13120210135694249407||Appointment needed
CarPRO Service Centre|Melaka City|14, Jalan Lagenda 3, Taman 1 Lagenda|012-967 6878|09:00-18:00;09:00-17:30;-;-|sv,br|2.2117|102.2468|9124966813868823687||
Towing Melaka F2T Services|Melaka City|9-1, Jalan BPM 13, Taman Bukit Piatu Mutiara|017-344 3141|24|to|2.2112|102.2684|3217586434359722959|t|
VAG Autoworks Seremban|Seremban|40-G, Lake View Square, Jalan S2 B1, Seremban 2|011-1666 6360|09:30-18:30;09:30-18:30;-|sv,br,en,el|2.6930|101.9168|2895612320425525409||VW, Audi, BMW and Mercedes
Opie MotorSport Garage|Seremban|93, Jalan S2 C3, Green Technology Park|019-677 4883|09:30-18:30;09:30-17:30;-|sv|2.6892|101.9244|2835782232224389082||BMW, Mercedes and Audi
PTA Autocare S2|Seremban|18, Jalan S2 C1, Seremban 2|018-399 8567|09:00-18:30;09:00-18:30;-|sv,ba,ac|2.6930|101.9185|9538587146138062412||
Q Work Enterprise|Seremban|5, Jalan Lombong Emas 10, Kawasan Industri Ringan|019-266 3949|10:00-22:00;10:00-23:00;-|sv|2.7508|101.9176|16283032605516994697||Cars, lorries and heavy machines
RSV Auto Service Centre|Seremban|Lot 1, Phase 11A, Senawang Light Industrial Estate|010-287 4170|10:00-19:00;10:00-20:00;-|sv,ac,en,ge,su,el|2.6778|101.9810|9558324745262543790||Ford, continental and Japanese cars
RTSB Workshop & Towing|Seremban|Lot 946, Jalan Seremban-Jelebu, Ampangan|012-662 5124|24|sv,ac,en,to|2.7398|101.9800|13164335239641015491|t|
MOG Towing Assist|Seremban|27, Jalan Bunga Raya 3, Taman Tasik Jaya|013-720 4268|24|to|2.7177|102.0034|1846627672159195505|t|
Barakah Automotive|Kuantan|Lot 1475, Jalan Sungai Soi, Kampung Pahang|019-224 9965|09:00-18:00;09:00-18:00;-|sv,ty,ba,ac,bo|3.7122|103.2900|17515010066488735622||
MNS Garage Workshop|Kuantan|B106-B110, Lorong Pandan Damai 1/17, Taman Casa Mutiara|011-1663 2100|09:30-18:00;09:30-18:00;-|sv,ty,ba,br,ac,su|3.7957|103.2510|10826174443749465793||
Emerald Auto Semambu|Kuantan|Lot 139, Kawasan Perindustrian Semambu|013-664 7171|08:30-18:00;08:30-18:00;-|sv,ac|3.8501|103.3337|12410422857569267542||
Conticaare Kuantan|Kuantan|Lorong Seri Damai Perdana 61, Paya Besar|019-521 9302|09:00-18:30;09:00-15:00;09:00-15:00|sv,br,ac,en,ge|3.7697|103.2492|5460721806376571191||Continental cars
Global Automotive Service|Kuantan|Lot 1474-C, Jalan Sungai Soi, Kampung Pahang|012-559 7207|08:30-18:30;08:30-18:30;08:30-17:00|sv,ac,en,ge,su,el|3.7120|103.2896|307407760270507479||
Kuantan Towing Service|Kuantan||09-640 0073|24|to|3.8077|103.3260|13853439035841916102|t|Flatbeds, also handles flat tyres and dead batteries
Kiran Towing Auto Services|Kuantan|2146, Lorong Seri Teruntum 85, Taman Liza|019-910 9966|24|to|3.8009|103.3164|17628332443924572520|t|
Mike Patin Automotive|Temerloh|Lorong Puncak Bukit, Kampung Paya Luas|013-988 5296|10:00-19:30;10:00-17:30;-|sv,su|3.4481|102.4541|9488017045491105343||
CS Temerloh|Temerloh|60 & 62, Jalan Chengal 2, Taman Chengal|012-310 5388|09:30-18:30;09:30-18:30;10:00-17:00|sv,ty,ba,en|3.4628|102.3947|2433461827771376840||
26 Auto Service Center|Mentakab|1, Jalan Industri 3/3B, Taman Perindustrian Temerloh|011-3782 3211|09:31-18:31;09:31-18:31;-|sv,su|3.4477|102.3455|9877232296995447387||
CarMedic Auto Repairs|George Town|80S, Jalan Mount Erskine|016-545 3369|09:00-18:30;09:00-18:30;-|sv,ty,br,ac,ge|5.4468|100.3024|3036022305188105705||
Muhammad Farid Auto Service|George Town|109, Jalan Transfer|016-458 6699|09:00-18:00;09:00-18:00;-|sv,ba,br|5.4210|100.3306|11859387973619880728||
Gurney Garage|George Town|394 & 396, Jalan Burma|016-437 0383|09:00-18:30;09:00-18:30;-|sv,ty,ba,ac|5.4341|100.3038|10894102436071686195||
G9 Automotive Garage|Bukit Mertajam|Lot 1619, Jalan Kulim, Cherok Tok Kun|017-713 3266|09:30-19:00;09:30-19:00;-|sv,ac,su|5.3475|100.4848|9123006314677029658||
Parkson Motor Car Repair|Bukit Mertajam|1005, Jalan Bukit Tengah|04-507 2984|09:00-19:00;09:00-19:00;-|sv,su,bo|5.3488|100.4348|16686845058818730392||
Tyreplus Well Done Auto Service|Bukit Mertajam|80, Lorong Limau Manis 3, Taman Limau Manis|04-502 5824|09:30-19:00;09:30-19:00;-|sv,ty|5.3510|100.4383|11172095551510975073||
Smart Autocare Garage|Bukit Mertajam|11A, Lorong Asas Jaya 11, Kawasan Industri Ringan Asas Jaya|012-417 4223|09:30-18:00;09:30-18:00;-|sv,su|5.3154|100.4600|4306753513640245638||
Auto Service 365|Butterworth|40, Jalan Sembilang 2, Seberang Jaya|011-1555 8365|24|sv,ty,ba|5.4035|100.3991|11424153186076892778|m|Comes to your home, office or the roadside
Double Eight Towing Service|Bukit Mertajam|Kampung Alma|011-2670 0677|24|ty,ba,to|5.3354|100.4633|10519527831950387909|t|Also helps with car lockouts
Muda Maju Towing|Butterworth|Jalan Permatang Nibong, Permatang Pauh|019-220 8625|24|to|5.3856|100.4189|15663213871103124348|t|
Bercard Auto|Ipoh|Block C-1, Bengkel Perindustrian MBI, Jalan Lahat, Falim|018-579 9796|09:00-19:00;09:00-19:00;-|sv,su,el|4.5838|101.0678|6506220197222131336||
Universal Auto Experts Solutions|Ipoh|27, Pusat Komersial, Jalan Jelapang 5|018-982 1026|09:00-19:00;09:00-15:00;-|sv,ty,br,ge,su|4.6421|101.0639|18284572991177726693||
SK Eurotech Repair|Ipoh|11A, Laluan Kangsar 7, off Jalan Kuala Kangsar|016-511 7188|09:00-18:00;09:00-17:00;-|sv,ac,su|4.6321|101.0841|1957578614254921400||Mercedes, BMW, Audi, VW and Porsche
New Auto Exe (Castrol Auto Service)|Ipoh|10, Jalan Ghazali Jawi, Taman Kin Mee|012-447 5000|10:00-19:00;10:00-19:00;-|sv,ty,ge,su|4.6094|101.0997|10340764071254960890||
Jeyarrahj Motors Workshop|Ipoh|396, Jalan Klian Intan, Buntong|012-999 9370|24|sv,ba,en,su,to|4.5977|101.0647|3039855592428647115|mt|Roadside help and jump starts
Towing Ipoh|Ipoh|42, Jalan Simpang Pulai, Kampung Kepayang|019-443 9981|24|to|4.5295|101.1322|17745345396622372522|t|
Shun Yi Workshop|Taiping|7, Lorong 19, Kawasan Perindustrian Ringan Tupai|016-292 9823|09:00-18:00;09:00-18:00;10:00-14:00|sv,su|4.8399|100.7395|9163911250675798331||
Kwong Seng Cheong Workshop|Taiping|430, Lorong Kilang 6, Kawasan Perindustrian Ringan Tupai|012-452 5994|09:00-18:00;09:00-18:00;-|sv,su|4.8400|100.7451|6505849262625557463||
WMG Auto Service|Taiping|1, Lorong Pengkalan 1, Taman Medan Pengkalan|012-542 2321|09:30-18:30;09:30-18:30;-|sv,ac,en,ge,el|4.8158|100.7250|5791347561094624726||
Umaira Group|Teluk Intan|13A, Lorong Sejati Waterfront, Taman Sejati Waterfront|019-503 0744|09:30-18:00;09:30-18:00;-|sv,ty|4.0157|101.0437|2140042948353358303||Also services hybrids
Hup Thong Lun Electrical Workshop|Teluk Intan|Jalan Intan 12, Bandar Baru|016-537 1533|09:00-19:45;09:00-19:45;-|sv,el|4.0169|101.0203|6204745163610957178||
Jiajia Car Services Centre|Kangar|1, Jalan Seri Embun, Taman Seri Embun|017-474 4778|09:00-19:00;09:00-19:00;-|sv|6.4262|100.2123|7480673298361638375||
DZ Auto Garage|Kangar|6, KM 11, Jalan Kaki Bukit, Kampung Darat|016-476 3457|10:00-21:00;10:00-21:00;-|sv|6.5217|100.2297|7816131613893012388||
Legacy Auto & Services|Kangar|Batu 1 1/4, Jalan Behor Temak, Kampung Alor Pulai|017-591 9519|09:00-19:00;09:00-19:00;-|sv,ge|6.4223|100.1843|5073891420402264997||Gearbox specialist
JST Auto Mechanic|Kangar||019-278 7828|09:30-18:30;09:30-18:30;-|sv|6.4353|100.2138|3436449722867614717||
Fix Service Center Inanam|Kota Kinabalu|Lot 1, Inanam Juta, Inanam|010-201 3439|08:30-17:30;08:30-17:30;-|sv,ty,ba|5.9861|116.1299|1192445983047610505||
13 Garage Kota Kinabalu|Kota Kinabalu|17, Lorong Pisang, Blend Industrial Estate, Kolombong|016-700 3813|09:00-18:00;09:00-18:00;-|sv|5.9756|116.1174|424593737784651644||
Borneo Maju Auto Service|Kota Kinabalu|Lot D4, 14, Jalan Bakau Nountun Baharu, Inanam|016-221 8650|08:30-17:30;08:30-17:30;-|sv,br,ac,en,su,el|5.9944|116.1257|10294130620783487040||
CL Auto Service & Repair|Kota Kinabalu|Lorong Anggur, Jalan Kolombong|011-3108 3317|08:00-17:00;08:00-17:00;-|sv,en|5.9885|116.1232|13426986220057572687||
A-Win Auto Workshop|Penampang|Jalan Dakata, Taman Manis|016-582 5843|09:00-17:30;09:00-17:30;-|sv,ac|5.9049|116.1020|13017662603040743199||
Vin Auto and Transports|Putatan|Jalan Putatan|016-835 6778|24|to|5.9035|116.0490|8337786703651245802|t|Covers Sabah and Sarawak
RG Sons Towing|Kota Kinabalu|Jalan Tuaran, Inanam|014-787 3886|24|to|6.0185|116.1605|15330536596890077032|t|
Towing Service KK|Kota Kinabalu|Lorong Pekan Menggatal 1, Menggatal|010-959 0613|24|to|6.0249|116.1554|14616995583663048140|t|
General Servicing Centre|Keningau|KM 1, Jalan Limbawan, Kampung Dangulad|016-833 1361|08:30-12:30,13:30-17:00;08:30-12:30,13:30-17:00;-|sv,ty,ba,to|5.3238|116.1520|363941161928290481|t|
Family Tyre Keningau|Keningau|Lot 14 & 15, The Pampang Cove, Jalan Limbawan|087-312 391|09:00-22:00;09:00-22:00;09:00-22:00|sv,ty|5.3306|116.1510|5616137767576546715||
Hua Dat Auto Service Centre|Tawau||016-824 9316|08:30-18:00;08:30-18:00;-|sv|4.2504|117.9137|7942101988161399572||
Triple 7 Services|Sandakan|4261, Lorong Sedco 12|011-1607 7720|08:00-17:00;08:00-17:00;-|sv|5.8731|118.0918|9176817689447324387||
CP Auto Garage|Sandakan|Lot 5-7, Block C, Lintas Industrial Park, Batu 8|014-554 4259|08:00-17:00;08:00-17:00;08:00-17:00;-|sv,br,en,ge,su|5.8694|118.0343|6615806672550271268||Gearbox specialist
JC Auto Services|Sandakan|9A, Block A, Jade Garden, Mile 1.5, North Road|089-215 330|08:30-17:30;08:30-17:30;-|sv,br,su|5.8624|118.1106|2213780821135731891||
Bengkel Soon Lee (LDU)|Lahad Datu|Lot 7 & 8, Jalan Dabak, off Jalan Dam|089-882 785|08:00-17:00;08:00-12:00;-|sv,bo|5.0358|118.3370|16047188709560021917||Closes for lunch, so call first
ECW Motorsports Kuching|Kuching|Lot 3235, Isthmus Showroom, Jalan Keruing|013-288 0651|08:30-18:30;08:30-18:30;-|sv|1.5690|110.4084|5517241860454342366||Petrol, hybrid and electric cars
Fortune Automotive|Kuching|2, Lorong Metro Park, Jalan Batu Kawa|016-889 3132|08:00-17:00;08:00-17:00;-|sv,en|1.5185|110.3272|9668684666345959943||Appointment needed
Profec Garage|Kota Samarahan|Lot 7671, Block 28, Muara Tuang|012-533 6946|08:00-17:00;08:00-17:00;-|sv|1.4719|110.4145|2783994952661281948||
F.T Auto Kuching|Kuching|33, Jalan Sungai Maong Tengah, Green Road|013-456 9696|09:00-18:00;09:00-15:00;-|sv,bo|1.5421|110.3328|3390102524208568205||Insurance claims and bodywork
Two L. Transport Towing|Kuching|241, Taman Dusun Indah, Jalan Matang|013-804 9918|24|to|1.5733|110.2768|16005269618208532255|t|
SB Towing Service|Kuching|Lot 3484, Jalan Stutong Baru|019-887 8123|24|sv,to|1.5007|110.3746|15842422782051605631|t|
Sri Aman 24 Hours Towing|Sri Aman|18-30, Jalan Temuai|014-786 7564|24|to|1.2248|111.4676|10613083839436864095|t|
Hao Hung Auto Repair|Sibu|80A, Jalan Lanang|019-566 6767|08:00-18:00;08:00-18:00;08:00-12:00|sv,bo|2.2781|111.8381|4273300805412750301||
Sunlun Auto Service|Sibu|4E, Jalan Kampung Dato|084-332 788|08:00-17:00;08:00-17:00;-|sv,ty,su|2.2933|111.8231|2749706498057445754||
Sing Lee Hin Tyre & Car Service|Sibu|4B, Lorong 27C, Jalan Oya|019-886 2588|08:00-17:30;08:00-17:30;-|sv,ty|2.3045|111.8510|14596953224882025481||
Leader Garage Bintulu|Bintulu|Lot 3665, Block 32, Jalan Sibiyu|086-310 226|08:00-12:00,13:00-17:30;08:00-12:00,13:00-17:30;-|sv|3.1807|113.0681|10884565933791082659||
2232 Repair & Service Car Centre|Bintulu|Lot 4983, Kampung Assyakirin|019-837 2232|09:00-18:00;09:00-18:00;09:00-15:00|sv,en|3.1664|113.0522|10725741935476487919||
E. M. Repair Centre|Miri|Lot 1570 & 1572, Jalan Piasau Utara 3G, Lutong|019-815 7788|09:00-17:00;09:00-17:00;09:00-17:00|sv|4.4435|114.0097|18165449430554623904||
Chong Brother Workshop|Miri|Jalan Jee Foh Utama|013-833 1661|08:00-17:00;08:00-17:00;-|sv|4.4115|113.9990|8270365903602225117||
WB AutoWorks|Miri|Lot 10754, Jalan Ilmu, Desa Senadin Phase 8|013-568 6665|08:30-17:00;08:30-18:00;-|sv|4.5017|114.0357|14208746363835486249||
LH Auto Car Service Centre|Miri||012-874 3317|08:00-17:00;08:00-17:00;-|sv|4.3286|113.9825|3973427398971273625||
BG Pro Auto Services|Kuala Terengganu|Kampung Banggol Tiang Kulat|013-739 4450|09:00-17:30;09:00-17:30;09:00-17:30;-|sv|5.3555|103.0950|1631113935234641954||
Petronas AutoExpert @ Smart Tech|Kuala Terengganu|Lot 1058K, Kawasan Perindustrian Chendering|013-915 8807|08:30-17:30;08:30-17:30;08:30-17:30;08:30-12:30,14:30-17:30|sv|5.2721|103.1647|14647869400201411250||
Probima Auto Supply & Services|Kuala Terengganu|Lot 17980, Kampung Mengabang Telong|019-934 9322|08:30-17:30;08:30-17:30;08:30-17:30;-|sv,su|5.4362|103.0529|15308324908251347491||
NTE Auto Services|Kuala Terengganu|PT 20523-K, Jalan Permint Perdana, Kampung Batin|010-907 9199|09:00-22:00;09:00-22:00;09:00-22:00;-|sv,ba,ac|5.3485|103.1296|5988442017505061154||
Petronas AutoExpert @ RS Auto|Kuala Terengganu|8503-D, Jalan Lapangan Terbang, Kampung Duyong|013-948 0071|09:00-18:00;09:00-18:00;09:00-18:00;-|sv|5.3666|103.1135|9307765371790735840||
Towing Services Terengganu|Marang|1, Laluan Persekutuan 3, Kampung Rusila|014-518 6330|24|to|5.2420|103.1889|4118281578519413801|t|
Azam Auto Kemaman|Chukai|19198, Jalan 1J3B/3, Kawasan Perindustrian Jakar|011-6879 7535|09:30-18:00;09:30-18:00;09:30-18:00;-|sv,ac|4.2046|103.4296|12369927007206916997||Air-con specialist
Pro Care Auto|Chukai|PT 12496, Jalan Kubang Kurus, Kampung Gong Pauh|09-858 3679|08:00-17:30;08:00-17:30;08:00-17:30;-|sv,en|4.2305|103.4202|4783399375826127339||
VH General Jaya|Labuan|Lot 24, Jalan Durian Tunjong, Court Light Industrial Park|011-2681 2311|08:00-17:00;08:00-17:00;-|sv|5.3242|115.2309|7300978061987740216||
FJ Star Venture|Labuan|Bandar Labuan|016-665 7697|08:30-17:30;08:30-17:30;-|sv|5.2821|115.2492|15680510583216830422||
PH Automotive Enterprise|Labuan|Lot 114, Court Light Industrial Park|016-509 6911|08:00-17:00;08:00-17:00;-|sv|5.3250|115.2287|10498195556246246772||`.split('\n').map(l=>{const [name,area,addr,tel,hrs,svc,lat,lng,cid,fl,note]=l.split('|');return{id:'g'+cid,name,area,addr,tel,hrs,svc:svc.split(','),pos:[+lat,+lng],cid,mob:fl.includes('m'),tow:fl.includes('t'),note}});
const JOBS=[['Battery, supplied and fitted',[[200,240],[240,300],[300,500]],'ba'],['Front brake pads',[80,200],'br'],['Front and rear brake pads',[150,350],'br'],['Full brake service',[600,800],'br'],['Air-con gas top-up',[80,120],'ac'],['Air-con coil cleaning',[80,120],'ac'],['Yearly air-con service',[100,300],'ac'],['Air-con compressor repair',[400,1500],'ac'],['Major service',[400,800],'sv']];
const MODE={come:'Mechanic comes to me',tow:'Tow my car',visit:'I’ll drive there'};
const STEP={come:['Requested','Accepted','On the way','Working','Done'],tow:['Requested','Accepted','On the way','Loaded','Done'],visit:['Requested','Accepted','In repair','Ready','Done']};
const ls={get(k,d){try{return JSON.parse(localStorage.getItem(k))??d}catch{return d}},set(k,v){try{localStorage.setItem(k,JSON.stringify(v))}catch{}}};
const uid=p=>p+Date.now().toString(36)+Math.random().toString(36).slice(2,6),pad=n=>String(n).padStart(2,'0');
const day=(d=new Date())=>d.getFullYear()+'-'+pad(d.getMonth()+1)+'-'+pad(d.getDate());
const showDay=s=>{const [y,m,d]=s.split('-');return new Date(y,m-1,d).toLocaleDateString('en-GB',{day:'numeric',month:'short',year:'numeric'})};
const when=t=>new Date(t).toLocaleString('en-GB',{weekday:'short',day:'numeric',month:'short',hour:'numeric',minute:'2-digit'}),rm=n=>'RM'+Number(n).toLocaleString('en-MY');
let tt;const toast=t=>{$('toast').textContent=t;$('toast').hidden=false;clearTimeout(tt);tt=setTimeout(()=>$('toast').hidden=true,5000)};

/* State. Records saved before the database answers (or without it) stay in this browser as `loc` */
let db=null,me=null,edit=false,status='wait',extra=[],R={},A={},mine=[],loc=ls.get('kv-loc',{r:{},m:{}}),shown=12,target=null,ans=null,hisFor=null,shopEdit=null,rFresh=false,aFresh=false;
const keepLoc=()=>ls.set('kv-loc',loc);
const shops=()=>{const ov=Object.fromEntries(extra.map(s=>[s.id,s]));return[...extra.filter(s=>!s.hide),...LIST.filter(s=>!ov[s.id])]};
const myReqs=()=>Object.entries({...loc.r,...(R[me]||{})}).map(([id,r])=>({...r,id,uid:me,a:A[me]?.[id]})).sort((a,b)=>b.at-a.at);
const garage=()=>[...mine,...Object.entries(loc.m).filter(([id])=>!mine.some(m=>m.id===id)).map(([id,d])=>({...d,id}))];
let chain=Promise.resolve();const q=(fn,bad)=>chain=chain.then(fn).then(()=>true,()=>{toast(bad||'That didn’t save. Check your connection and try again.');return false});
const mergeDoc=(path,has,body)=>db.doc(path)[has?'update':'set'](body);
async function saveReq(id,r){
 const full={...(R[me]?.[id]||loc.r[id]||{}),...r};loc.r[id]=full;keepLoc();draw();
 if(status!=='live'||!rFresh)return;
 if(await q(()=>mergeDoc('requests/'+me,!!R[me],{r:{[id]:full}}),'Saved in this browser only. Your access to this site may be view-only.')){R[me]={...R[me],[id]:full};delete loc.r[id];keepLoc();draw()}}
async function dropReq(id){delete loc.r[id];keepLoc();if(R[me]?.[id]&&db){const n={...R[me]};delete n[id];if(await q(()=>db.doc('requests/'+me).set({r:n})))R[me]=n}draw()}
async function saveMine(id,d){loc.m[id]=d;keepLoc();draw();if(status!=='live'||!me)return;
 if(await q(()=>db.doc(`data/users/${me}/${id}`).set(d),'Saved in this browser only. Your access to this site may be view-only.')){mine=[...mine.filter(m=>m.id!==id),{...d,id}];delete loc.m[id];keepLoc();draw()}}
async function dropMine(id){delete loc.m[id];keepLoc();if(db&&mine.some(m=>m.id===id)&&await q(()=>db.doc(`data/users/${me}/${id}`).delete()))mine=mine.filter(m=>m.id!==id);draw()}
async function saveAns(r,a){const n={...(r.a||{}),...a,t:Date.now()};if(await q(()=>mergeDoc('replies/'+r.uid,!!A[r.uid],{r:{[r.id]:n}}))){A[r.uid]={...A[r.uid],[r.id]:n};draw()}}

const km=s=>{const p=AREAS[$('area').value],c=s.pos||AREAS[s.area];if(!c)return 9999;return Math.hypot((p[0]-c[0])*111,(p[1]-c[1])*111)+(ISLE[$('area').value]===ISLE[s.area]?0:200)};
const place=a=>AREAS[a]&&AREAS[a][2]!==a?a+', '+AREAS[a][2]:a||'';
const myt=()=>{const d=new Date(Date.now()+288e5);return{d:d.getUTCDay(),t:pad(d.getUTCHours())+':'+pad(d.getUTCMinutes())}};
const hrs=(s,d)=>{if(s.hrs==='24')return'00:00-24:00';const [wk,sat,sun,fri,mon]=s.hrs.split(';');return d===0?sun:d===6?sat:d===5&&fri?fri:d===1&&mon?mon:wk};
const isOpen=s=>{const n=myt();return hrs(s,n.d).split(',').some(x=>{const [a,b]=x.split('-');return b&&(a<b?n.t>=a&&n.t<b:n.t>=a||n.t<b)})};
const nice=h=>h==='-'?'closed':h.replaceAll('-',' to ').replaceAll(',',' and ');
const mobile=t=>/^(\+?6)?01/.test(t.replace(/\D/g,'')),wa=(t,x)=>{let n=t.replace(/\D/g,'');if(n[0]==='0')n='6'+n;return'https://wa.me/'+n+'?text='+encodeURIComponent(x)};
const text=r=>[`Hello ${r.shop}, I need help with my car.`,`How: ${r.mode==='come'?'Please send a mechanic to me':r.mode==='tow'?'Please tow my car':'I will drive to you'}`,`Problem: ${r.prob}`,r.car&&`Car: ${r.car}`,r.mode==='visit'?`Preferred time: ${when(r.when)}`:`Location: ${r.loc}, ${place(r.area)}`,`Name: ${r.name}`,`Phone: ${r.tel}`,r.note&&`Notes: ${r.note}`].filter(Boolean).join('\n');

function found(all){const k=$('need').value,t=$('q').value.trim().toLowerCase(),far=+$('dist').value;return shops().filter(s=>(!k||s.svc.includes(k))&&(all||t||km(s)<=far)&&(!t||[s.name,place(s.area),s.addr,s.note,...s.svc.map(x=>SVC[x])].join(' ').toLowerCase().includes(t))&&(!$('fopen').checked||isOpen(s))&&(!$('fmob').checked||s.mob)&&(!$('fsun').checked||hrs(s,0)!=='-')).sort((a,b)=>$('sort').value==='name'?a.name.localeCompare(b.name):km(a)-km(b))}
function none(){const n=$('q').value.trim()?null:found(1).sort((a,b)=>km(a)-km(b))[0],off=n&&km(n)<1000;return`<div class="empty" style="grid-column:1/-1"><h3>No workshop matches</h3><p>${off&&!(ISLE[n.area]!==ISLE[$('area').value])?`The nearest one listed is ${esc(n.name)} in ${esc(n.area)}, about ${Math.round(km(n))} km away.`:'Try another service or remove a filter.'}</p><div class="r">${off?'<button class="b go" data-wide>Show any distance</button>':''}<button class="b" data-clear>Clear filters</button></div></div>`}
function drawFind(){
 const l=found(),k=$('need').value,n=myt();$('count').textContent=`${l.length} ${l.length===1?'workshop':'workshops'} ${k?'for '+SVC[k].toLowerCase()+' ':''}${$('q').value.trim()?'found in Malaysia':'near '+$('area').value}`;$('gm').href='https://www.google.com/maps/search/'+encodeURIComponent('car workshop near '+place($('area').value)+', Malaysia');$('gm').textContent='Search Google Maps near '+$('area').value;
 $('list').innerHTML=l.slice(0,shown).map(s=>{const o=isOpen(s),h=hrs(s,n.d);return`<article class="shop"><div class="t"><h3>${esc(s.name)}</h3><span class="km">${km(s)<1?'Under 1':'~'+Math.round(km(s))} km</span></div><p class="m">${esc([s.addr,(s.addr||'').includes(s.area)?(AREAS[s.area]||[])[2]:place(s.area)].filter(Boolean).join(', '))}</p>
<p><span class="${o?'on':'off'}">${o?'Open now':'Closed now'}</span>, ${s.hrs==='24'?'24 hours':'today '+esc(nice(h))}</p><p>${s.svc.map(x=>esc(SVC[x]||x)).join(', ')}</p>${s.note?`<p class="s m">${esc(s.note)}</p>`:''}
<div class="r"><b>${esc(s.tel)}</b>${s.mob?'<span class="tag">Comes to you</span>':''}${s.tow?'<span class="tag">Tows</span>':''}</div>
<div class="r" style="margin-top:0"><button class="b go" data-req="${esc(s.id)}">${s.mob?'Request mechanic':s.svc.join()==='to'?'Request tow':'Request a slot'}</button>${s.cid?`<a class="b q" target="_blank" rel="noopener" href="https://maps.google.com/maps?cid=${esc(s.cid)}">Google Maps</a>`:''}${edit?`<button class="b q" data-eds="${esc(s.id)}">Edit</button>`:''}</div></article>`}).join('')||none();
 $('more').hidden=l.length<=shown}

const EST=new Set(ls.get('kv-est',[1,6]));
const range=j=>Array.isArray(j[1][0])?j[1][$('size').value]:j[1];
function drawPrices(){
 $('jobs').innerHTML=JOBS.map((j,i)=>{const [a,b]=range(j);return`<label class="job"><input type="checkbox" data-job="${i}" ${EST.has(i)?'checked':''}><span>${j[0]}</span><span class="trk"><i style="left:${a/15}%;width:${Math.max((b-a)/15,1.5)}%"></i></span><span>RM${a} to ${b}</span></label>`}).join('');sum()}
function sum(){const p=JOBS.filter((_,i)=>EST.has(i)).map(range),a=p.reduce((s,x)=>s+x[0],0),b=p.reduce((s,x)=>s+x[1],0);$('sn').textContent=p.length?`${p.length} ${p.length===1?'job':'jobs'}, roughly`:'Your estimate';$('st').textContent=p.length?`RM${a.toLocaleString()} to ${b.toLocaleString()}`:'Tick a job';$('sd').textContent=p.length?'Ask for a written quote before work starts.':'The total appears here.';$('sgo').hidden=!p.length;ls.set('kv-est',[...EST])}

function card(r,desk){
 const st=STEP[r.mode]||STEP.visit,a=r.a||{},s=a.step||0,no=r.cancel?'Cancelled':a.no?'Declined':'',end=no||s===4,sh=shops().find(x=>x.id===r.sid);
 const line=no?(r.cancel?'The driver cancelled this request.':'The workshop can’t take this job.'):s===0?(desk?'Waiting for your answer':sh?'Now contact the workshop so they know.':'Waiting for the workshop.'):`${esc(a.mech)} ${desk?'is assigned':'is your mechanic'}${a.eta&&s<3?', expected '+when(a.eta):''}`;
 const d=`data-id="${esc(r.id)}" data-u="${esc(r.uid)}"`;
 const btn=desk?(end?'':s===0?`<button class="b go" data-acc ${d}>Accept job</button><button class="b" data-no ${d}>Decline</button>`:`<button class="b go" data-next ${d}>Mark ${st[s+1].toLowerCase()}</button>`)
 :end?`${s===4&&!no?`<button class="b go" data-log ${d}>Add to service history</button>`:''}<button class="b q" data-del ${d}>Delete</button>`
 :`${s===0&&sh&&mobile(sh.tel)?`<a class="b go" target="_blank" rel="noopener" href="${esc(wa(sh.tel,text(r)))}">Send on WhatsApp</a>`:''}<button class="b q" data-copy ${d}>Copy details</button><button class="b" data-can ${d}>Cancel request</button>`;
 return`<article class="rq"><div class="st"><b>${no||st[s]}</b><p>${line}</p>${no?'':`<ol class="steps">${st.map((x,i)=>`<li class="${i<=s?'d':''}">${x}</li>`).join('')}</ol>`}</div>
<div class="i"><h3>${esc(r.prob)}, ${esc(r.shop)}</h3><p>${MODE[r.mode]||''}${r.car?', '+esc(r.car):''}</p><p>${r.mode==='visit'?when(r.when):esc(r.loc)+', '+esc(place(r.area))}</p>${desk?`<p><b>${esc(r.name)}, ${esc(r.tel)}</b></p>`:sh&&!end?`<p>Workshop phone: <b>${esc(sh.tel)}</b></p>`:''}${r.note?`<p>“${esc(r.note)}”</p>`:''}
${a.quote||a.msg?`<div class="quote">${a.quote?`<b>Quote: ${rm(a.quote)}</b>${r.ok?' (approved)':''}`:''}${a.msg?`<p>${esc(a.msg)}</p>`:''}${a.quote&&!r.ok&&!desk&&!end?`<button class="b go" style="margin-top:8px" data-ok ${d}>Approve quote</button>`:''}</div>`:''}
<p class="s m">Created ${when(r.at)}</p><div class="r">${btn}</div></div></article>`}
function drawReqs(){
 const l=myReqs(),live=l.filter(r=>!r.cancel&&!r.a?.no&&(r.a?.step||0)<4);$('nr').textContent='Requests'+(live.length?` (${live.length})`:'');
 $('rnote').textContent=status==='live'?'Each request also appears on this site’s workshop desk. Workshops that don’t use the desk need a WhatsApp message or a call.':status==='wait'?'Connecting to your saved requests…':'Requests are saved in this browser only, because shared saving isn’t available here. Send each one by WhatsApp or phone.';
 $('reqs').innerHTML=l.map(r=>card(r)).join('')||'<div class="empty"><h3>No requests yet</h3><p>Choose a workshop, and follow the job here from request to done.</p><a class="b go" href="#find">Find a workshop</a></div>'}
function drawDesk(){
 $('adds').hidden=$('lfor').hidden=!edit;
 if(!edit){$('dnote').textContent='For workshop staff: see requests from drivers, accept jobs, send quotes and update progress.';$('dlist').innerHTML=status==='wait'?'<div class="empty"><h3>Checking your access…</h3></div>':'<div class="empty"><h3>Staff access needed</h3><p>Ask the site’s owner to invite you as an Editor, then open this page again.</p></div>';return}
 $('dnote').textContent='Every driver’s request to every workshop arrives here. The driver sees your answers straight away.';
 const all=Object.entries(R).flatMap(([u,m])=>Object.entries(m).map(([id,r])=>({...r,id,uid:u,a:A[u]?.[id]}))),v=$('dfor').value,names=[...new Set(all.map(r=>r.shop))].sort();
 $('dfor').innerHTML='<option value="">All workshops</option>'+names.map(n=>`<option>${esc(n)}</option>`).join('');$('dfor').value=names.includes(v)?v:'';
 const rank=r=>r.cancel||r.a?.no||r.a?.step===4?2:r.a?.step?1:0,l=all.filter(r=>!$('dfor').value||r.shop===$('dfor').value).sort((a,b)=>rank(a)-rank(b)||b.at-a.at),n=all.filter(r=>!rank(r)).length;
 $('nd').textContent='Workshop desk'+(n?` (${n} new)`:'');$('dlist').innerHTML=l.map(r=>card(r,1)).join('')||'<div class="empty"><h3>No jobs waiting</h3><p>New driver requests appear here by themselves.</p></div>'}
function drawGar(){
 const g=garage(),v=g.filter(x=>x.k==='v');$('cars').innerHTML=v.map(x=>`<option value="${esc(x.model+', '+x.plate)}">`).join('');
 $('gar').innerHTML=v.map(x=>{const h=g.filter(y=>y.k==='h'&&y.v===x.id).sort((a,b)=>b.date.localeCompare(a.date)),nx=h.find(y=>y.next)?.next,tot=h.reduce((s,y)=>s+(+y.cost||0),0);
 return`<article class="veh"><div class="t"><div class="r"><span class="pl">${esc(x.plate)}</span><h3>${esc(x.model)}</h3></div><div class="r"><button class="b go" data-his="${esc(x.id)}">Add service record</button><button class="b q" data-delv="${esc(x.id)}">Remove</button></div></div>
<p style="margin:12px 0">${nx?`<span class="${nx<day()?'off':'on'}">${nx<day()?'Service overdue since':'Next service due'} ${showDay(nx)}</span>`:'No next service date set'}${tot?`. ${rm(tot)} spent so far.`:''}</p>
${h.map(y=>`<div class="h"><span class="m">${showDay(y.date)}</span><span><b>${esc(y.work)}</b><br><span class="s m">${[y.shop,y.km&&Number(y.km).toLocaleString()+' km'].filter(Boolean).map(esc).join(', ')}</span></span><span style="text-align:right"><b>${y.cost?rm(y.cost):''}</b><br><button data-delh="${esc(y.id)}">Delete</button></span></div>`).join('')}</article>`}).join('')||'<div class="empty"><h3>No vehicles yet</h3><p>Add your car once. Its details will be offered when you make a request.</p></div>'}
const draw=()=>{drawFind();drawReqs();drawGar();drawDesk()};

function openReq(s){target=s;$('rs').textContent=s.name+', '+s.area+(isOpen(s)?'':' (closed now)');$('r-err').textContent='';
 $('r-mode').innerHTML=Object.entries(MODE).filter(([k])=>k==='visit'?s.svc.join()!=='to':k==='come'?s.mob:s.tow).map(([k,v])=>`<option value="${k}">${v}</option>`).join('');
 $('r-prob').innerHTML=s.svc.map(k=>`<option>${esc(SVC[k]||k)}</option>`).join('')+'<option>Something else</option>';const k=$('need').value;if(k&&s.svc.includes(k))$('r-prob').value=SVC[k];
 const p=ls.get('kv-me',{});for(const f of['name','tel','car'])if(!$('r-'+f).value&&p[f])$('r-'+f).value=p[f];md();$('d-req').showModal()}
const md=()=>{const v=$('r-mode').value==='visit';$('l-loc').hidden=v;$('l-when').hidden=!v};
function openShop(s){shopEdit=s||null;$('f-shop').reset();$('s-err').textContent='';$('sht').textContent=s?'Edit workshop':'Add a workshop';$('s-area').value=s?.area||$('area').value;
 if(s){for(const k of['name','tel','addr'])$('s-'+k).value=s[k]||'';$('s-all').checked=s.hrs==='24';if(s.hrs!=='24'){const x=s.hrs.split(';')[0].split('-');$('s-from').value=x[0];$('s-to').value=x.at(-1);$('s-sun').checked=hrs(s,0)!=='-'}$('s-mob').checked=s.mob;$('s-tow').checked=s.tow}
 for(const k in SVC)$('x-'+k).checked=s?s.svc.includes(k):k==='sv';$('d-shop').showModal()}
function openHis(v,r){hisFor=v;$('f-his').reset();$('h-err').textContent='';$('h-date').value=day();if(r){$('h-work').value=r.prob;$('h-shop').value=r.shop;$('h-cost').value=r.a?.quote||''}$('d-his').showModal()}
const VIEWS=['find','prices','requests','garage','desk'];
function route(top){const x=location.hash.slice(1),h=VIEWS.includes(x)?x:'find';for(const v of VIEWS)$('v-'+v).hidden=v!==h;document.querySelectorAll('nav a').forEach(a=>a.hash==='#'+h?a.setAttribute('aria-current','page'):a.removeAttribute('aria-current'));if(top)scrollTo(0,0)}

$('state').innerHTML=Object.keys(STATES).map(a=>`<option>${a}</option>`).join('');$('s-area').innerHTML=Object.entries(STATES).map(([k,l])=>`<optgroup label="${k}">${l.map(a=>`<option>${a}</option>`).join('')}</optgroup>`).join('');
const MAIN={Johor:'Johor Bahru',Kedah:'Alor Setar',Kelantan:'Kota Bharu','Kuala Lumpur':'Kuala Lumpur centre',Melaka:'Melaka City','Negeri Sembilan':'Seremban',Pahang:'Kuantan',Penang:'George Town',Perak:'Ipoh',Perlis:'Kangar',Sabah:'Kota Kinabalu',Sarawak:'Kuching',Selangor:'Shah Alam',Terengganu:'Kuala Terengganu'};
const setTown=t=>{const st=AREAS[t][2];$('state').value=st;$('area').innerHTML=STATES[st].map(a=>`<option>${a}</option>`).join('');$('area').value=t};setTown(AREAS[ls.get('kv-area')]?ls.get('kv-area'):'Kuala Lumpur centre');
$('need').innerHTML='<option value="">Any service</option>'+Object.entries(SVC).map(([k,v])=>`<option value="${k}">${v}</option>`).join('');
$('s-svc').innerHTML=Object.entries(SVC).map(([k,v])=>`<label class="tick"><input type="checkbox" id="x-${k}">${v}</label>`).join('');
const re=()=>{shown=12;drawFind()};$('area').addEventListener('change',()=>{ls.set('kv-area',$('area').value);re()});$('state').addEventListener('change',()=>{const st=$('state').value;setTown(MAIN[st]||STATES[st][0]);ls.set('kv-area',$('area').value);re()});for(const i of['need','sort','dist','fopen','fmob','fsun'])$(i).addEventListener('change',re);$('q').addEventListener('input',re);
const jump=()=>{$('results').scrollIntoView();$('count').focus({preventScroll:true})};$('see').addEventListener('click',jump);$('more').addEventListener('click',()=>{shown+=12;drawFind()});
$('quick').addEventListener('submit',e=>{e.preventDefault();const k=$('need').value,l=shops().filter(s=>isOpen(s)&&km(s)<=60).sort((a,b)=>km(a)-km(b)),s=l.find(s=>s.mob&&(!k||s.svc.includes(k))),t=l.find(s=>s.tow);
 if(s)openReq(s);else if(t){openReq(t);toast('No mobile mechanic is listed near '+$('area').value+', so this is the nearest tow truck.')}else{toast('No mobile mechanic or tow truck is listed near '+$('area').value+'. Here are the closest workshops.');jump()}});
$('size').addEventListener('change',drawPrices);$('jobs').addEventListener('change',e=>{const i=+e.target.dataset.job;e.target.checked?EST.add(i):EST.delete(i);sum()});
$('sgo').addEventListener('click',()=>{const k=[...new Set([...EST].map(i=>JOBS[i][2]))];$('need').value=k.length===1?k[0]:'';re();location.hash='find';setTimeout(jump,60)});
$('r-mode').addEventListener('change',md);$('dfor').addEventListener('change',drawDesk);$('addv').addEventListener('click',()=>{$('v-err').textContent='';$('d-veh').showModal()});$('adds').addEventListener('click',()=>openShop());
const on=(f,fn)=>$('f-'+f).addEventListener('submit',e=>{e.preventDefault();const er=fn();if(typeof er==='string'){$({req:'r',ans:'a',veh:'v',his:'h',shop:'s'}[f]+'-err').textContent=er;return}$('d-'+f).close();$('f-'+f).reset()});
const val=i=>$(i).value.trim();
on('req',()=>{const m=val('r-mode');if(m!=='visit'&&!val('r-loc'))return'Say where the car is so they can find you.';if(m==='visit'&&!val('r-when'))return'Choose a date and time.';if(m==='visit'&&new Date(val('r-when'))<new Date())return'Choose a time that hasn’t passed.';if(!val('r-name'))return'Enter your name.';if(val('r-tel').replace(/\D/g,'').length<9)return'Enter your full phone number.';
 ls.set('kv-me',{name:val('r-name'),tel:val('r-tel'),car:val('r-car')});saveReq(uid('r'),{at:Date.now(),sid:target.id,shop:target.name,mode:m,prob:val('r-prob'),loc:val('r-loc'),area:$('area').value,when:val('r-when'),car:val('r-car'),name:val('r-name'),tel:val('r-tel'),note:val('r-note')});location.hash='requests';toast('Request created. Now contact the workshop.')});
on('ans',()=>{if(!val('a-mech'))return'Enter the mechanic’s name.';const visit=ans.mode==='visit';if(!visit&&!(+val('a-eta')>0))return'Enter the minutes to arrive.';saveAns(ans,{step:1,mech:val('a-mech'),eta:visit?0:Date.now()+val('a-eta')*6e4,quote:+val('a-quote')||0,msg:val('a-msg')})});
on('veh',()=>{if(!val('v-model')||!val('v-plate'))return'Enter the model and number plate.';saveMine(uid('v'),{k:'v',model:val('v-model'),plate:val('v-plate').toUpperCase()})});
on('his',()=>{if(!val('h-work')||!val('h-date'))return'Enter the work done and its date.';saveMine(uid('h'),{k:'h',v:hisFor,work:val('h-work'),date:val('h-date'),cost:+val('h-cost')||0,km:+val('h-km')||0,next:val('h-next'),shop:val('h-shop')});location.hash='garage'});
on('shop',()=>{const all=$('s-all').checked,svc=Object.keys(SVC).filter(k=>$('x-'+k).checked),h=val('s-from')+'-'+val('s-to');if(!val('s-name')||val('s-tel').replace(/\D/g,'').length<9)return'Enter a name and a full phone number.';if(!all&&(!val('s-from')||!val('s-to')||val('s-from')===val('s-to')))return'Enter opening and closing times.';if(!svc.length)return'Tick at least one service.';
 const o=shopEdit,area=$('s-area').value,sameH=o&&o.hrs!=='24'&&!all&&o.hrs.split(';')[0].split('-')[0]===val('s-from')&&o.hrs.split(';')[0].split('-').at(-1)===val('s-to')&&(hrs(o,0)!=='-')===$('s-sun').checked;
 const id=o?.id||uid('w'),d={name:val('s-name'),area,addr:val('s-addr'),tel:val('s-tel'),hrs:sameH?o.hrs:all?'24':`${h};${h};${$('s-sun').checked?h:'-'}`,svc,mob:$('s-mob').checked,tow:$('s-tow').checked,note:o?.note||'',cid:o?.cid||'',pos:o&&o.area===area?o.pos:AREAS[area]};q(()=>db.doc('shops/'+id).set(d)).then(ok=>ok&&toast('Workshop saved for everyone.'))});
document.addEventListener('click',e=>{const b=e.target.closest('button');if(!b)return;const d=b.dataset,has=k=>k in d,get=()=>({...(R[d.u]?.[d.id]||loc.r[d.id]),id:d.id,uid:d.u,a:A[d.u]?.[d.id]});
 const sure=()=>{if(d.sure)return true;d.sure=1;b.textContent='Tap again to confirm';return false};
 if(has('x'))b.closest('dialog').close();else if(d.req)openReq(shops().find(s=>s.id===d.req));else if(d.eds)openShop(shops().find(s=>s.id===d.eds));
 else if(has('wide')){$('dist').value='9999';re()}
 else if(has('clear')){$('dist').value='50';$('need').value=$('q').value='';for(const i of['fopen','fmob','fsun'])$(i).checked=false;re()}
 else if(has('acc')){ans=get();$('l-eta').hidden=ans.mode==='visit';$('a-err').textContent='';$('d-ans').showModal()}
 else if(has('no')){if(sure())saveAns(get(),{no:true})}else if(has('next')){const r=get();saveAns(r,{step:Math.min(4,(r.a?.step||0)+1)})}
 else if(has('can')){if(sure())saveReq(d.id,{cancel:true})}else if(has('ok'))saveReq(d.id,{ok:true})
 else if(has('del')){if(sure())dropReq(d.id)}
 else if(has('log')){const r=get(),v=garage().filter(x=>x.k==='v'),m=v.find(x=>(r.car||'').toUpperCase().includes(x.plate))||v[0];if(m)openHis(m.id,r);else{location.hash='garage';toast('Add your vehicle first, then log this job.')}}
 else if(has('copy'))navigator.clipboard.writeText(text(get())).then(()=>toast('Details copied.'),()=>toast('Copying was blocked here.'));
 else if(d.his)openHis(d.his);else if(d.delh){if(sure())dropMine(d.delh)}else if(d.delv){if(sure()){garage().filter(x=>x.v===d.delv).forEach(x=>dropMine(x.id));dropMine(d.delv)}}});
addEventListener('hashchange',()=>route(1));drawPrices();draw();route();

(async()=>{
 const slow=setTimeout(()=>{if(status==='wait'){status='local';draw()}},12000);
 try{const [d,u]=await Promise.all([window.claude?.use('db'),window.claude?.use('user')]);me=u&&d?await u.id():null;edit=!!(d&&u&&await u.canEdit());db=d||null}catch{db=null}
 if(!db||!me){clearTimeout(slow);status='local';me=me||null;
  if(db)db.collection('shops').onSnapshot(s=>{extra=s.docs.map(x=>({...x.data(),id:x.id}));drawFind()},()=>{});draw();return}
 const lost=()=>{status='local';draw()},rows=s=>Object.fromEntries(s.docs.map(x=>[x.id,x.data().r||{}]));let sent=false;
 const flush=()=>{if(sent||!rFresh)return;sent=true;clearTimeout(slow);status='live';for(const [id,r] of Object.entries(loc.r))saveReq(id,r);for(const [id,m] of Object.entries(loc.m))saveMine(id,m)};
 db.collection('shops').onSnapshot(s=>{extra=s.docs.map(x=>({...x.data(),id:x.id})).filter(x=>x.name&&x.hrs&&Array.isArray(x.svc));drawFind()},()=>{});
 db.collection('requests').onSnapshot(s=>{R=rows(s);if(!s.metadata.fromCache){rFresh=true;flush()}draw()},lost);
 db.collection('replies').onSnapshot(s=>{A=rows(s);draw()},lost);
 db.collection('data/users/'+me).onSnapshot(s=>{mine=s.docs.map(x=>({...x.data(),id:x.id}));drawGar()},()=>{});
})();
}
</script>
<script type="module">const h=self.claude?.hot,$=i=>document.getElementById(i),v=e=>/checkbox|radio/.test(e.type)?e.checked:e.value,was={},t={},L=new Promise(r=>addEventListener('DOMContentLoaded',r)).then(()=>document.querySelectorAll('input,textarea,select').forEach(e=>{if(/^[cr]|-o/.test(e.type)||!/[^a-z](file|select-m.*|pass(wd|words?|code|phrase|port)?|pwd|[a-z]*(secret|token)|(api|private)[\W_]*keys?|cc(n.*)?|(credit|debit)?card(n.*)?|cv[vc]|security[\W_]*(code|num.*)|ssn|iban|pin(code)?|t?otp|(account|routing)[\W_]*n(um(ber)?|o)|one-time)[^a-z]/i.test(['',e.type,e.id,e.name,e.autocomplete,e.ariaLabel,e.placeholder,e.labels?.[0]?.textContent,''].join().replace(/[A-Z]+/g,c=>' '+c)))was[e.id]=v(e)}));let n=0;for(const x of['keydown','pointerdown'])addEventListener(x,e=>e.isTrusted&&(n=0),true);addEventListener('input',e=>{t[e.target.id]=1;h?.snapshot(()=>({_:Object.keys(t).filter(i=>i in was&&$(i)).map(i=>[i,was[i],v($(i))]),n:n+1}))},true);h?.ready(async d=>{await L;if((n=d.n|0)<9)d._?.forEach(([i,a,b])=>{const e=$(i),c=e&&v(e);if(e&&was[i]===a&&c!==b)if(b===!!b)e.click();else if(e.value=b,e.value!==b)e.value=c;else for(const x of['input','change'])e.dispatchEvent(new Event(x,{bubbles:true}))})})</script>
</body></html>
