"""Informe visual de la fase 3 (sinergias por pares) → results/phase3/index.html.

Dos vistas: combos (pares que mejoran la build y superan a su mejor pieza suelta) y mejoras
sueltas (cada único, keystone, notable de ascensión o soporte de linaje por separado), sobre las
builds base de la fase 2. Mismo estilo que los informes del cribado y de la fase 2.
"""
from __future__ import annotations

import gzip
import json
import math
from pathlib import Path

from optimizer.screen_html import WEB

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "results" / "phase3"


def main() -> int:
    rows = [json.loads(l) for l in gzip.open(OUT / "raw.jsonl.gz", "rt")]
    rows = [r for r in rows if not r.get("error")]
    assets = json.loads((WEB / "assets.json").read_text())
    icons = json.loads((WEB / "icons.json").read_text())
    gem_icon = {g["name"]: g.get("icon") for g in assets["gems"].values() if not g.get("support")}
    node_by_name = {}
    for nid, n in assets["nodes"].items():
        if n.get("type") == "Keystone" or n.get("asc"):
            node_by_name.setdefault(n["dn"], n)
    pr = json.loads((ROOT / "results" / "prices.json").read_text())
    prices = {**pr.get("uniques", {}), **pr.get("lineage", {})}
    lineage = set(pr.get("lineage", {}))

    def piece(name: str) -> dict:
        base = name.split(" (en lugar de ")[0]
        n = node_by_name.get(base)
        kind = "keystone" if n and n["type"] == "Keystone" else "ascensión" if n else "linaje" if base in lineage else "único"
        return {"n": name, "k": kind, "i": n.get("icon") if n else None, "p": prices.get(base),
                "sd": (n or {}).get("sd")}

    combos, singles = [], []
    for r in rows:
        head = {"a": r["ascendancy"], "s": r["gem"], "si": gem_icon.get(r["gem"]), "b": r["budget"], "dps": round(r.get("baseDPS") or 0)}
        for p in r.get("topExtra") or []:
            combos.append({**head, "A": piece(p["a"]), "B": piece(p["b"]), "t": p["kind"],
                           "ex": math.exp(p["extra"]), "g": math.exp(p["gain"]),
                           "ga": math.exp(p.get("ga") or 0), "gb": math.exp(p.get("gb") or 0)})
        for q in r.get("topSingles") or []:
            if q["gain"] > 0.005:
                singles.append({**head, "A": piece(q["what"]), "g": math.exp(q["gain"])})
    used = {x["i"] for c in combos + singles for x in ([c["A"], c["B"]] if "B" in c else [c["A"]]) if x["i"]}
    used |= {c["si"] for c in combos + singles if c["si"]}
    ic = {"icons": {k: v for k, v in icons["icons"].items() if k in used},
          "portraits": {k: v for k, v in icons["portraits"].items() if k in {r["ascendancy"] for r in rows}}}
    data = {"combos": combos, "singles": singles}
    html = TEMPLATE.replace("__DATA__", json.dumps(data, ensure_ascii=False, separators=(",", ":"))) \
                   .replace("__ICONS__", json.dumps(ic, separators=(",", ":"))) \
                   .replace("__N__", str(len(rows)))
    (OUT / "index.html").write_text(html)
    print(f"results/phase3/index.html: {len(combos)} combos, {len(singles)} mejoras sueltas, {len(html) // 1024} KB")
    return 0


TEMPLATE = r"""<!DOCTYPE html>
<html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>PoE2 · Fase 3: sinergias</title>
<meta name="claude:search" content="Ranking interactivo de sinergias de Path of Exile 2: pares de únicos, keystones, nodos de ascensión y soportes de linaje que mejoran builds ya optimizadas, al estilo de la tabla de builds de poe.ninja. Se filtra por ascensión, presupuesto y tipo de par y se ordena por la mejora. Tema oscuro con iconos del juego.">
<style>
:root{--bg:#121519;--panel:#1a1f26;--row2:#202730;--line:#2b333d;--txt:#d8dde3;--mut:#8a96a3;--acc:#3fc380;--gold:#c08a3e}
*{box-sizing:border-box;min-width:0}body{margin:0;background:var(--bg);color:var(--txt);font:14px/1.4 system-ui,Segoe UI,Roboto,sans-serif}
header{padding:16px 20px;border-bottom:1px solid var(--line);background:var(--panel)}h1{margin:0 0 4px;font-size:20px}
header p{margin:0;color:var(--mut);font-size:13px;max-width:1100px}
.bar{display:flex;gap:10px;flex-wrap:wrap;padding:12px 20px;align-items:center;background:var(--panel);border-bottom:1px solid var(--line);position:sticky;top:0;z-index:5}
.bar select,.bar input{background:#1d232b;color:var(--txt);border:1px solid var(--line);border-radius:6px;padding:6px 8px;font-size:14px}
.bar label{color:var(--mut);font-size:13px;display:flex;gap:6px;align-items:center}
.tabs button{background:#1d232b;color:var(--mut);border:1px solid var(--line);padding:6px 12px;border-radius:6px;cursor:pointer;font-size:14px}
.tabs button.on{color:var(--txt);border-color:var(--acc)}.count{margin-left:auto;color:var(--mut)}
.wrap{overflow-x:auto}table{border-collapse:collapse;width:100%}th{background:var(--panel);text-align:left;font-weight:600;padding:8px 10px;border-bottom:1px solid var(--line);cursor:pointer;white-space:nowrap;font-size:13px}
th.num,td.num{text-align:right}th.sorted::after{content:" ▾";color:var(--acc)}td{padding:6px 10px;border-bottom:1px solid #222a33;vertical-align:middle}
tr:nth-child(even) td{background:var(--row2)}tr:hover td{background:#26303b}td.num{font-variant-numeric:tabular-nums;white-space:nowrap}
.asc{display:flex;align-items:center;gap:8px;white-space:nowrap}.asc img{width:34px;height:34px;border-radius:6px}
.sk{display:flex;align-items:center;gap:8px}.sk img{width:30px;height:30px;border-radius:50%;border:1px solid #3a4450}.sk small{display:block;color:var(--mut)}
.pc{display:inline-flex;align-items:center;gap:6px;padding:3px 8px 3px 3px;border-radius:6px;background:#2b3440;margin:2px 0;white-space:nowrap}
.pc img{width:26px;height:26px;border-radius:4px}.pc .ph{width:26px;height:26px;border-radius:4px;display:inline-block}
.pc.único .ph{background:var(--gold)}.pc.linaje .ph{background:#3d7ad6}.pc small{color:var(--mut)}
.plus{color:var(--mut);margin:0 4px}.good{color:var(--acc);font-weight:600}.mut{color:var(--mut)}
#tip{position:fixed;z-index:20;pointer-events:none;background:#161b21;border:1px solid #3a4450;border-radius:8px;padding:10px 12px;max-width:320px;display:none;font-size:13px}
#tip h4{margin:0 0 4px}#tip ul{margin:4px 0 0;padding-left:16px;color:var(--mut)}
.more{display:block;margin:14px auto;padding:8px 18px;background:#1d232b;color:var(--txt);border:1px solid var(--line);border-radius:6px;cursor:pointer}
</style></head><body>
<header><h1>Fase 3 · sinergias por pares</h1>
<p>__N__ builds base de la fase 2 (las 2 mejores por ascensión en presupuesto medio y caro). «Mejora» = DPS/defensa frente a la build base (+10 % = 10 % mejor en ln DPS + 0,5·ln(Vida+EE)). En combos, «extra» = lo que añade el par sobre la mejor de sus dos piezas sueltas. Keystones y notables se suman sin pagar el camino ni el límite de puntos de ascensión: comprueba que caben. Precios en divines (poe.ninja).</p></header>
<div class="bar"><span class="tabs"><button id="tC" class="on">Combos</button> <button id="tS">Mejoras sueltas</button></span>
<label>Ascensión <select id="fA"><option value="">Todas</option></select></label>
<label>Presupuesto <select id="fB"><option value="">Todos</option><option>medio</option><option>caro</option></select></label>
<label>Tipo <select id="fT"><option value="">Todos</option></select></label>
<label>Buscar <input id="fQ" placeholder="único, keystone…" size="14"></label><span class="count" id="cnt"></span></div>
<div class="wrap"><table><thead id="th"></thead><tbody id="tb"></tbody></table></div><button class="more" id="more">Mostrar más</button><div id="tip"></div>
<script>
{
const D=__DATA__,IC=__ICONS__;
const esc=s=>String(s??'').replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
const pct=x=>{const v=(x-1)*100;return (v>=0?'+':'')+v.toFixed(v>-10&&v<10?1:0)+'%'};
const fmt=v=>v>=1e6?(v/1e6).toFixed(1)+'M':v>=1e3?Math.round(v/1e3)+'k':Math.round(v);
let tab='combos',sortK='ex',limit=150,view=[];
const fA=document.getElementById('fA'),fB=document.getElementById('fB'),fT=document.getElementById('fT'),fQ=document.getElementById('fQ');
[...new Set([...D.combos,...D.singles].map(r=>r.a))].sort().forEach(a=>fA.insertAdjacentHTML('beforeend',`<option>${esc(a)}</option>`));
function types(){fT.innerHTML='<option value="">Todos</option>'+[...new Set(tab==='combos'?D.combos.map(r=>r.t):D.singles.map(r=>r.A.k))].sort().map(t=>`<option>${esc(t)}</option>`).join('')}
function pc(x,i){const src=x.i&&IC.icons[x.i];return `<span class="pc ${esc(x.k)}" data-p="${i}">${src?`<img src="${src}" alt="">`:'<span class="ph"></span>'}<span>${esc(x.n)}<br><small>${esc(x.k)}${x.p!=null?' · '+x.p.toFixed(1)+' div':''}</small></span></span>`}
function head(){const c=tab==='combos'?[['a','Ascensión'],['s','Habilidad'],['','Par'],['t','Tipo'],['ex','Extra',1],['g','Mejora del par',1],['ga','A sola',1],['gb','B sola',1]]:[['a','Ascensión'],['s','Habilidad'],['','Mejora suelta'],['g','Mejora',1]];
 document.getElementById('th').innerHTML='<tr>'+c.map(([k,t,n])=>`<th class="${n?'num':''} ${k===sortK?'sorted':''}" data-k="${k}">${t}</th>`).join('')+'</tr>';
 document.querySelectorAll('th[data-k]').forEach(th=>th.dataset.k&&(th.onclick=()=>{sortK=th.dataset.k;head();apply()}))}
function row(r,i){const p=IC.portraits[r.a],si=r.si&&IC.icons[r.si];
 const L=`<td><div class="asc">${p?`<img src="${p}" alt="">`:''}${esc(r.a)}</div></td><td><div class="sk">${si?`<img src="${si}" alt="">`:''}<div>${esc(r.s)}<small>${esc(r.b)} · base ${fmt(r.dps)} DPS</small></div></div></td>`;
 if(tab==='combos')return `<tr>${L}<td>${pc(r.A,i+'a')}<span class="plus">+</span>${pc(r.B,i+'b')}</td><td class="mut">${esc(r.t)}</td><td class="num good">${pct(r.ex)}</td><td class="num">${pct(r.g)}</td><td class="num mut">${pct(r.ga)}</td><td class="num mut">${pct(r.gb)}</td></tr>`;
 return `<tr>${L}<td>${pc(r.A,i+'a')}</td><td class="num good">${pct(r.g)}</td></tr>`}
function apply(){const src=tab==='combos'?D.combos:D.singles,a=fA.value,b=fB.value,t=fT.value,q=fQ.value.toLowerCase();
 view=src.filter(r=>(!a||r.a===a)&&(!b||r.b===b)&&(!t||(tab==='combos'?r.t===t:r.A.k===t))&&(!q||(r.A.n+' '+(r.B?r.B.n:'')+' '+r.s).toLowerCase().includes(q)));
 const k=sortK||'g';view.sort((x,y)=>typeof x[k]==='string'?x[k].localeCompare(y[k]):(y[k]??0)-(x[k]??0));
 document.getElementById('cnt').textContent=view.length+' filas';render()}
function render(){document.getElementById('tb').innerHTML=view.slice(0,limit).map(row).join('');document.getElementById('more').style.display=view.length>limit?'block':'none'}
function setTab(t){tab=t;sortK=t==='combos'?'ex':'g';limit=150;document.getElementById('tC').classList.toggle('on',t==='combos');document.getElementById('tS').classList.toggle('on',t!=='combos');types();head();apply()}
document.getElementById('tC').onclick=()=>setTab('combos');document.getElementById('tS').onclick=()=>setTab('singles');
[fA,fB,fT,fQ].forEach(e=>e.addEventListener('input',()=>{limit=150;apply()}));document.getElementById('more').onclick=()=>{limit+=300;render()};
const tip=document.getElementById('tip');
document.addEventListener('mousemove',e=>{const el=e.target.closest('[data-p]');if(!el){tip.style.display='none';return}
 const id=el.dataset.p,r=view[parseInt(id)],x=id.endsWith('b')?r.B:r.A;if(!x||!x.sd){tip.style.display='none';return}
 tip.innerHTML=`<h4>${esc(x.n)}</h4><div class="mut">${esc(x.k)}</div><ul>${x.sd.map(s=>`<li>${esc(s)}</li>`).join('')}</ul>`;
 tip.style.display='block';let X=e.clientX+14,Y=e.clientY+14;if(X+tip.offsetWidth>innerWidth)X=e.clientX-tip.offsetWidth-14;if(Y+tip.offsetHeight>innerHeight)Y=innerHeight-tip.offsetHeight-8;tip.style.left=X+'px';tip.style.top=Y+'px'});
addEventListener('claude:export',e=>e.detail.setRows('#tb',view.map(r=>tab==='combos'?{Ascensión:r.a,Habilidad:r.s,Presupuesto:r.b,A:r.A.n,B:r.B.n,Tipo:r.t,Extra:pct(r.ex),Mejora:pct(r.g)}:{Ascensión:r.a,Habilidad:r.s,Presupuesto:r.b,Mejora:r.A.n,Valor:pct(r.g)})));
setTab('combos');
}
</script></body></html>"""


if __name__ == "__main__":
    raise SystemExit(main())
