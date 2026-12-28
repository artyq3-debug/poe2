"""Web de la clasificación final (results/final/index.html): cuatro listas × tres presupuestos.

Junta las tres pasadas (un objetivo, área y defensa) con las mismas listas que optimizer/final_report.py, pero sin
cortar en las 40 primeras: buscando una habilidad se ve su puesto aunque sea bajo. Pensada para el móvil.
"""
from __future__ import annotations

import json
import os

from optimizer.final_report import MIN_HIT, BUDGET_NAME, OUT, best_per_pair, lists_for, load, worst_hit
from optimizer.phase2_report import ferocity_factor
from optimizer.realistic import adjust
from optimizer.screen import OUT as SCREEN_OUT
from optimizer.screen_html import WEB

KEYS = ("pn", "st", "area", "def", "tank")

TEMPLATE = r"""<!DOCTYPE html>
<html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>PoE2: clasificación de builds (parche 1.0.1)</title>
<style>
:root{--bg:#121519;--panel:#1a1f26;--row:#1d232b;--line:#2e3742;--txt:#dde2e8;--mut:#98a4b1;--acc:#3fc380;--warn:#f0b14a}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--txt);font:15px/1.4 system-ui,"Segoe UI",Roboto,sans-serif}
.wrap{max-width:1040px;margin:0 auto;padding:0 14px 40px}h1{font-size:21px;margin:18px 0 4px;text-wrap:balance}
p.sub{margin:0 0 12px;color:var(--mut);font-size:14px;max-width:70ch}
.bar{position:sticky;top:env(safe-area-inset-top,0px);z-index:5;background:var(--bg);padding:8px 0;border-bottom:1px solid var(--line)}
.seg{display:flex;gap:4px;margin-bottom:6px}.seg button{flex:1;min-width:0;min-height:42px;border:1px solid var(--line);background:var(--panel);color:var(--mut);
border-radius:8px;font:inherit;font-size:13px;padding:4px 6px;cursor:pointer}.seg button[aria-pressed=true]{background:#234234;border-color:var(--acc);color:#fff;font-weight:600}
.f{display:flex;gap:6px}.f input,.f select{flex:1;min-width:0;min-height:42px;background:var(--panel);color:var(--txt);border:1px solid var(--line);border-radius:8px;padding:0 10px;font:inherit;font-size:16px}
:focus-visible{outline:2px solid var(--acc);outline-offset:1px}
#info{color:var(--mut);font-size:13px;margin:10px 0}
details.b{background:var(--row);border:1px solid var(--line);border-radius:10px;margin-bottom:8px}
summary{list-style:none;cursor:pointer;display:grid;grid-template-columns:32px 42px 1fr auto;gap:10px;align-items:center;padding:9px 12px}
summary::-webkit-details-marker{display:none}.rk{color:var(--mut);font-variant-numeric:tabular-nums;text-align:right;font-size:14px}
.ic{position:relative;width:42px;height:42px}.ic img.s,.ic .ph{width:38px;height:38px;border-radius:50%;border:1px solid #46525f;background:#2a323c;display:block}
.ic img.a{position:absolute;right:-3px;bottom:-3px;width:21px;height:21px;border-radius:5px;border:1px solid #111;object-fit:cover}
.nm{min-width:0}.nm b{display:block;overflow-wrap:anywhere}.nm small{color:var(--mut);display:block}
.v{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}.v b{font-size:17px}.v small{display:block;color:var(--mut)}
.body{border-top:1px solid var(--line);padding:12px}.g{display:grid;grid-template-columns:repeat(auto-fit,minmax(125px,1fr));gap:8px 14px;margin-bottom:12px}
.g div{font-size:15px;font-variant-numeric:tabular-nums}.g span{display:block;color:var(--mut);font-size:12.5px}
h3{font-size:13px;color:var(--mut);margin:12px 0 5px;font-weight:600}.ch{display:flex;flex-wrap:wrap;gap:5px}.ch span,.ch button{font:inherit;font-size:13px;color:var(--txt);background:#2b3440;border:0;border-radius:6px;padding:4px 8px}
.ch .u{background:#40321d;color:#f1cf95}.ch button{display:flex;align-items:center;gap:6px;cursor:pointer;min-height:36px;text-align:left}.ch button img{width:27px;height:27px;border-radius:5px}
.sd{margin:6px 0 0;padding:8px 10px;background:#151a20;border-radius:8px;font-size:13px;color:var(--mut)}.sd b{color:var(--txt)}
.w{color:var(--warn);font-size:13px;margin:0 0 10px}#more{width:100%;min-height:46px;background:var(--panel);border:1px solid var(--line);color:var(--txt);border-radius:8px;font:inherit;cursor:pointer}
.notes{color:var(--mut);font-size:14px;max-width:70ch}.notes li{margin-bottom:6px}
#L{flex-wrap:wrap}#L button{flex:1 1 30%}
@media(max-width:480px){summary{grid-template-columns:24px 42px 1fr auto;gap:8px;padding:9px 8px}.seg button{font-size:12.5px;padding:4px 2px}}
</style></head><body><div class="wrap">
<h1>Clasificación de builds de PoE2</h1><p class="sub">__SUMMARY__</p>
<div class="bar"><div class="seg" id="L" role="group" aria-label="Lista"></div><div class="seg" id="B" role="group" aria-label="Presupuesto"></div>
<div class="f"><input id="q" placeholder="Habilidad" aria-label="Buscar habilidad"><select id="a" aria-label="Ascensión"><option value="">Ascensión: todas</option></select></div></div>
<p id="info" aria-live="polite"></p><div id="list"></div><button id="more">Mostrar más</button>
<h2 style="font-size:17px">Cómo leerlo</h2><ul class="notes">__NOTES__</ul></div>
<script>
const R=__ROWS__,LS=__LISTS__,IC=__ICONS__,N=__NODES__;
const sec=x=>(x<10?x.toFixed(1):Math.round(x)).toString().replace('.',',')+' s';
const LN={pn:'Como poe.ninja',st:'Jefe real',area:'Área',def:'Con defensa',tank:'Inmortal'},BN={barato:'0–10 div',medio:'10–50 div',caro:'+50 div'};
const INFO=__INFO__;
const $=i=>document.getElementById(i),esc=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const fmt=v=>v==null?'—':v>=1e6?(v/1e6).toFixed(v>=1e7?1:2).replace('.',',')+' M':v>=1e3?Math.round(v/1e3)+' k':String(Math.round(v));
const top0=()=>{const y=document.querySelector('.bar').offsetTop;const t=$('L').parentNode.previousElementSibling;const z=t.offsetTop+t.offsetHeight+8;if(scrollY>z)scrollTo(0,z)};
let l='pn',b='medio',lim=40;
function seg(el,o,get,set){for(const k in o){const x=document.createElement('button');x.textContent=o[k];x.onclick=()=>{set(k);lim=40;draw();top0()};x.dataset.k=k;$(el).appendChild(x)}}
seg('L',LN,0,k=>l=k);seg('B',BN,0,k=>b=k);
[...new Set(R.map(r=>r.a))].sort().forEach(a=>{const o=document.createElement('option');o.value=o.textContent=a;$('a').appendChild(o)});
const nb=id=>{const n=N[id];if(!n)return'';const s=IC.icons[n.icon];return `<button data-n="${id}">${s?`<img src="${s}" alt="">`:''}${esc(n.dn)}</button>`};
function card(i,rk){const r=R[i],p=IC.portraits[r.a],s=r.i&&IC.icons[r.i];
 const main=l==='pn'?[fmt(r.pob),fmt(r.d)+' real']:l==='area'?[sec(r.cl),fmt(r.d)+' DPS']:l==='tank'?[fmt(r.h),fmt(r.d)+' DPS']:[fmt(r.d),fmt(r.h)+' golpe'];
 return `<details class="b" data-i="${i}"><summary><span class="rk">${rk}</span><span class="ic">${s?`<img class="s" src="${s}" alt="">`:'<span class="ph"></span>'}${p?`<img class="a" src="${p}" alt="">`:''}</span>
 <span class="nm"><b>${esc(r.s)}</b><small>${esc(r.a)}${r.p?' · '+esc(r.p):''}</small></span><span class="v"><b>${main[0]}</b><small>${main[1]}</small></span></summary><div class="body"></div></details>`}
function body(r){const kv=(k,v)=>`<div><span>${k}</span>${v}</div>`,ch=(a,c)=>a.map(x=>`<span class="${c||''}">${esc(x)}</span>`).join('');
 return (r.n?`<p class="w">DPS recortado: ${esc(r.n)}. Path of Building da ${fmt(r.pob)}.</p>`:'')+'<div class="g">'+kv('DPS contra un jefe',fmt(r.d))+kv('Limpiar un grupo',sec(r.cl))+kv('Enemigos por uso','unos '+String(r.t).replace('.',','))+
 kv('Mayor golpe que aguanta',fmt(r.h))+kv('Vida',fmt(r.l))+kv('Escudo de energía',fmt(r.e))+kv('Aguante sin parar',r.m==null?'—':r.m>=60?'sin límite':Math.round(r.m)+' s')+kv('Precio aproximado',String(r.c).replace('.',',')+' div')+'</div>'+
 `<h3>Arma</h3><div class="ch"><span>${esc(r.w||'Sin arma')}</span></div>`+(r.u.length?`<h3>Únicos</h3><div class="ch">${ch(r.u,'u')}</div>`:'')+(r.x.length?`<p class="w" style="margin-top:8px">Sin precio conocido: ${esc(r.x.join(', '))}</p>`:'')+
 `<h3>Soportes</h3><div class="ch">${ch(r.sup)}</div>`+(r.o.length?`<h3>Espíritu y otras gemas</h3><div class="ch">${ch(r.o)}</div>`:'')+
 `<h3>Ascensión y piedras clave (toca para leerlas)</h3><div class="ch">${r.an.concat(r.ks).map(nb).join('')}</div><div class="sd" hidden></div>`+
 (r.nn.length?`<h3>Notables del árbol</h3><div class="ch">${r.nn.map(nb).join('')}</div><div class="sd" hidden></div>`:'')}
function draw(){for(const[e,v]of[['L',l],['B',b]])$(e).querySelectorAll('button').forEach(x=>x.setAttribute('aria-pressed',x.dataset.k===v));
 const q=$('q').value.trim().toLowerCase(),a=$('a').value,all=LS[b][l],v=all.map((i,k)=>[i,k+1]).filter(([i])=>(!a||R[i].a===a)&&(!q||R[i].s.toLowerCase().includes(q)));
 $('info').textContent=INFO[l][b]+(q||a?` Coinciden ${v.length} de ${all.length}; el número es su puesto en la lista completa.`:` ${all.length} builds.`);
 $('list').innerHTML=v.slice(0,lim).map(x=>card(...x)).join('')||'<p class="notes">Ninguna build de esta lista coincide. Prueba con otro presupuesto o con el nombre en inglés.</p>';$('more').hidden=v.length<=lim;$('more').style.display=v.length>lim?'':'none'}
document.addEventListener('toggle',e=>{const d=e.target;if(d.matches&&d.matches('details.b')&&d.open){const x=d.querySelector('.body');if(!x.innerHTML)x.innerHTML=body(R[+d.dataset.i])}},true);
document.addEventListener('click',e=>{const n=e.target.closest('[data-n]');if(!n)return;const o=n.parentNode.nextElementSibling,x=N[n.dataset.n];if(!o.hidden&&o.dataset.c===n.dataset.n){o.hidden=true;return}
 o.dataset.c=n.dataset.n;o.hidden=false;o.innerHTML=`<b>${esc(x.dn)}</b><br>${(x.sd||[]).map(esc).join('<br>')}`});
$('q').oninput=$('a').oninput=()=>{lim=40;draw();top0()};$('more').onclick=()=>{lim+=60;draw()};draw();
</script></body></html>"""

NOTES = [
    "El DPS sale de Path of Building 0.28.0 (parche 1.0.1) contra un jefe final, con cargas llenas y resistencias al 75 %.",
    "Las habilidades que gastan cargas, piden cadáveres, Gloria o aturdir llevan el DPS recortado a lo que calculo que se "
    "puede mantener (2 cargas por segundo, por ejemplo). Es una estimación mía y al abrir la build sale también el dato de Path of Building.",
    "Área son los segundos en limpiar un grupo de mapa (25 enemigos normales y un raro, con vida estimada). El daño que sobra no cuenta.",
    "Golpe es el mayor golpe que aguantas del tipo de daño que peor llevas.",
    "poe.ninja no recorta nada, así que compara sus cifras con la pestaña «Como poe.ninja».",
    "Cuento auras, un estandarte, una marca, una maldición y un grito si caben en el Espíritu. No cuento varias maldiciones a la vez ni objetos espejo.",
    "Fuera quedan las builds que se quedan sin maná o sin vida en menos de 5 segundos atacando.",
    "Precio: únicos, runas y soportes de linaje según poe.ninja; los raros son una estimación.",
    "La búsqueda es aproximada: puede haber versiones mejores de cada build.",
]


def main() -> int:
    data = load()
    assets = json.loads((WEB / "assets.json").read_text())
    icons = json.loads((WEB / "icons.json").read_text())
    nodes_all, gems = assets["nodes"], assets["gems"]
    index, out, lists, info = {}, [], {}, {k: {} for k in KEYS}

    def add(r):
        if id(r) in index:
            return index[id(r)]
        typ = lambda ids, t: [str(x) for x in ids if nodes_all.get(str(x), {}).get("type") == t]
        v = (r.get("variant") or {}).get("label") or ""
        note = adjust(dict(r["detail"], part=v))["note"] if r.get("kind") else ""
        if ferocity_factor(r) < 0.999:
            note = "; ".join(x for x in (note, "Ferocity gasta una carga por uso y solo se recuperan unas 2 por segundo") if x)
        index[id(r)] = len(out)
        w = (r.get("items") or {}).get("Weapon 1", {})
        sup = r.get("supports", [])
        out.append({
            "a": r["ascendancy"], "s": r["gem"], "p": v if v not in ("Base", r["gem"]) else "",
            "i": gems.get(r.get("gemId"), {}).get("icon"), "d": round(r["DPS"]), "pob": round(r["pobDPS"]), "n": note,
            "cl": round(r["clear"], 2), "t": round(r.get("targets") or 1, 1), "h": round(worst_hit(r)), "l": r.get("Life"),
            "e": r.get("EnergyShield"), "m": r.get("manaSecs"), "c": round(r.get("price") or 0, 1), "w": w.get("name") or w.get("base"),
            "u": sorted(set((r.get("uniques") or {}).values())), "x": r.get("unpriced") or [], "sup": sup,
            "o": [x.lstrip("@") for x in r["spirit"]] if isinstance(r.get("spirit"), list) else [],
            "an": typ(r.get("ascNodes") or [], "Notable"), "ks": typ(r.get("tree") or [], "Keystone"), "nn": typ(r.get("tree") or [], "Notable"),
        })
        return index[id(r)]

    for b in ("barato", "medio", "caro"):
        rb = [r for r in data if r["budget"] == b]
        lists[b] = {}
        for k, (title, score) in zip(KEYS, [("", lambda r: r["pobDPS"] if worst_hit(r) >= MIN_HIT else -1), *lists_for(b).items()]):
            lists[b][k] = [add(r) for r in best_per_pair(rb, score) if score(r) > 0]
            hit = title.split("golpes de ")[-1].split(" k")[0]
            info[k][b] = {"pn": "Ordenadas por el DPS de Path of Building, sin descontar cargas, como hace poe.ninja. Debajo, lo que calculo que se mantiene contra un jefe.",
                          "st": "Más daño a un jefe descontando las cargas que no da tiempo a recuperar, aguantando golpes de casi 6 k.",
                          "area": "Más daño repartido entre grupos, para limpiar mapas, aguantando golpes de casi 6 k.",
                          "def": f"Más daño a un jefe entre las que aguantan golpes de {hit} k o más.",
                          "tank": "Las que aguantan el golpe más grande, con 100 k de DPS como mínimo."}[k]
    used = {x for r in out for k in ("ks", "an", "nn") for x in r[k]}
    nodes = {k: {x: v.get(x) for x in ("dn", "icon", "sd")} for k, v in nodes_all.items() if k in used}
    need = {n["icon"] for n in nodes.values()} | {r["i"] for r in out}
    ic = {"icons": {k: v for k, v in icons["icons"].items() if k in need}, "portraits": icons["portraits"]}
    dump = lambda o: json.dumps(o, ensure_ascii=False, separators=(",", ":")).replace("</", "<\\/")
    summary = (f"{len(data):,}".replace(",", ".") + " builds con equipo realista (raros, únicos y gemas 18–20), ordenadas de cinco maneras y por presupuesto. "
               "Toca una para ver el equipo, los soportes y el árbol.")
    summary += os.environ.get("WEB_NOTE", "")
    html = TEMPLATE
    for k, v in (("SUMMARY", summary), ("NOTES", "".join(f"<li>{n}</li>" for n in NOTES)), ("ROWS", dump(out)), ("LISTS", dump(lists)),
                 ("ICONS", dump(ic)), ("NODES", dump(nodes)), ("INFO", dump(info))):
        html = html.replace(f"__{k}__", v)
    (OUT / "index.html").write_text(html)
    miss = [n["dn"] for n in nodes.values() if n["icon"] not in ic["icons"]]
    print(f"{OUT}/index.html: {len(out)} builds, {len(html) // 1024} KB; sin icono: {len(miss)} nodos, "
          f"{len({r['s'] for r in out if r['i'] not in ic['icons']})} habilidades; sin retrato: {sorted({r['a'] for r in out} - set(ic['portraits']))}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
