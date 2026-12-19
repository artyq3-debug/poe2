"""Informe visual del cribado al estilo poe.ninja → results/screen/index.html (un solo fichero).

Una fila por ascensión × habilidad: retrato de la ascensión, icono de la habilidad, DPS de PoB y
DPS contra jefe corregido (optimizer/realistic.py), barra de tipos de daño, vida, EE, salud
efectiva, keystones y notables de ascensión con icono, soportes. Al pasar el cursor por el DPS:
usos/s, crítico, bonificación crítica, probabilidad de golpe, proyectiles, radio y tipos de daño.

Uso: python3 -m optimizer.icons && python3 -m optimizer.screen_html
"""
from __future__ import annotations

import gzip
import json
from pathlib import Path

from optimizer.details import row_key
from optimizer.realistic import all_scenarios
from optimizer.screen import OUT

WEB = OUT / "web"


def load_details() -> dict:
    p = OUT / "details.jsonl.gz"
    lines = gzip.open(p, "rt").read().splitlines() if p.exists() else []
    if not lines and (OUT / "details.jsonl").exists():
        lines = (OUT / "details.jsonl").read_text().splitlines()
    out = {}
    for l in lines:
        if l.strip():
            d = json.loads(l)
            if not d.get("error"):
                out[row_key(d)] = d
    return out


def build_rows() -> list[dict]:
    det = load_details()
    cond = json.loads((OUT / "condicionadas.json").read_text())
    assets = json.loads((WEB / "assets.json").read_text())
    gems = assets["gems"]
    supp_color = {g["name"]: g.get("color") for g in gems.values() if g.get("support")}
    rows = []
    with gzip.open(OUT / "raw.jsonl.gz", "rt") as f:
        for l in f:
            r = json.loads(l)
            if r.get("error") or not r.get("DPS"):
                continue
            d = det.get(row_key(r), {})
            g = gems.get(r["gemId"], {})
            sc = all_scenarios(d) if d else {}
            ehp = d.get("TotalEHP", r.get("TotalEHP"))
            nodes = d.get("nodes") or {}
            tags = r.get("tags") or ""
            rows.append({
                "a": r["ascendancy"], "c": r["class"], "s": r["gem"], "i": g.get("icon"),
                "dps": round(r["DPS"]), "boss": round(sc["medio"]["dps"]) if sc else None,
                "bossLo": round(sc["pesimista"]["dps"]) if sc else None,
                "bossHi": round(sc["optimista"]["dps"]) if sc else None,
                "kind": sc["medio"]["kind"] if sc else None, "note": sc["medio"]["note"] if sc else "",
                "life": r.get("Life"), "es": r.get("EnergyShield"), "ehp": round(ehp) if ehp else None,
                "ehpNote": d.get("ehpNote"), "w": r.get("weapon"),
                "sup": [[n, supp_color.get(n)] for n in r.get("supports", [])],
                "ks": nodes.get("keystones", []), "an": nodes.get("ascNotables", []), "nn": nodes.get("notables", []),
                "speed": d.get("Speed"), "crit": d.get("CritChance"), "cm": d.get("CritMultiplier"),
                "hitc": d.get("HitChance"), "proj": d.get("ProjectileCount"), "rad": d.get("AreaOfEffectRadius"),
                "types": {k: round(v) for k, v in (d.get("hitByType") or {}).items()},
                "dot": {k: round(d[k]) for k in ("BleedDPS", "PoisonDPS", "IgniteDPS") if d.get(k)},
                "hit": round(d["TotalDPS"]) if d.get("TotalDPS") else None,
                "aoe": "AoE" in tags, "projT": "Projectile" in tags, "minion": "Minion" in tags,
                "tags": tags, "cond": cond.get(r["gem"]), "granted": r.get("grantedBy"),
                "corpse": "Detonate Dead" in r["gem"] or bool(d.get("explodeCorpse")),
            })
    return rows


TEMPLATE = r"""<!DOCTYPE html>
<html lang="es"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>PoE2 · Cribado de builds</title>
<meta name="claude:search" content="Ranking interactivo de builds de Path of Exile 2 al estilo de la tabla de builds de poe.ninja: una fila por clase de ascensión y habilidad con retrato, icono de la habilidad, DPS, vida, escudo de energía y salud efectiva. Se filtra por ascensión, habilidad y tipo de daño, se ordena por columnas y al pasar el cursor muestra el desglose del daño. Tema oscuro con iconos del juego.">
<style>
:root{--bg:#121519;--panel:#1a1f26;--row:#1d232b;--row2:#202730;--line:#2b333d;--txt:#d8dde3;--mut:#8a96a3;--acc:#3fc380;
--phys:#9aa3ad;--fire:#d9442b;--cold:#3c78c8;--light:#f2c230;--chaos:#d63aa0;--bleed:#8e1b1b;--poison:#5aa02c;--ign:#ff7a2f}
*{box-sizing:border-box}body{margin:0;background:var(--bg);color:var(--txt);font:14px/1.35 system-ui,Segoe UI,Roboto,sans-serif}
header{padding:16px 20px;border-bottom:1px solid var(--line);background:var(--panel)}
h1{margin:0 0 4px;font-size:20px}header p{margin:0;color:var(--mut);font-size:13px;max-width:1100px}
.bar{display:flex;gap:10px;flex-wrap:wrap;padding:12px 20px;align-items:center;background:var(--panel);border-bottom:1px solid var(--line);position:sticky;top:0;z-index:5}
.bar select,.bar input{background:var(--row);color:var(--txt);border:1px solid var(--line);border-radius:6px;padding:6px 8px}
.bar label{color:var(--mut);font-size:13px;display:flex;gap:6px;align-items:center}
.count{margin-left:auto;color:var(--mut)}
table{border-collapse:collapse;width:100%}th{position:sticky;top:57px;background:var(--panel);z-index:4;text-align:left;font-weight:600;
padding:8px 10px;border-bottom:1px solid var(--line);cursor:pointer;white-space:nowrap;font-size:13px}th.num{text-align:right}
th.sorted::after{content:" ▾";color:var(--acc)}td{padding:6px 10px;border-bottom:1px solid #222a33;vertical-align:middle}
tr:nth-child(even) td{background:var(--row2)}tr:hover td{background:#26303b}td.num{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}
.asc{display:flex;align-items:center;gap:8px;white-space:nowrap}.asc img{width:36px;height:36px;border-radius:6px;object-fit:cover}
.asc small{display:block;color:var(--mut);font-size:11px}
.sk{display:flex;align-items:center;gap:8px}.sk img{width:34px;height:34px;border-radius:50%;border:1px solid #3a4450}
.sk .ph{width:34px;height:34px;border-radius:50%;background:#2a323c;display:inline-block}
.dps{display:inline-block;min-width:92px;cursor:help}.dps b{font-weight:600}.dmgbar{display:flex;height:4px;margin-top:4px;border-radius:2px;overflow:hidden;background:#2a323c}
.tag{display:inline-block;font-size:11px;padding:1px 6px;border-radius:9px;margin-left:4px;background:#2b3440;color:var(--mut)}
.tag.warn{background:#4a3517;color:#f0b14a}.tag.aoe{background:#173a2b;color:#5fd39a}.tag.st{background:#3a2a17;color:#e0a35b}
.nodes{display:flex;gap:3px;flex-wrap:wrap}.nodes img{width:30px;height:30px;border-radius:5px;border:1px solid #3a4450;cursor:help}
.nodes img.ks{border-color:#b68a3b}.sup{display:flex;gap:3px;flex-wrap:wrap}.sup span{font-size:11px;padding:2px 6px;border-radius:4px;background:#2b3440;white-space:nowrap}
.sup span.c1{border-left:3px solid #d05050}.sup span.c2{border-left:3px solid #4fbf5f}.sup span.c3{border-left:3px solid #4f8fdf}
.mut{color:var(--mut)}#tip{position:fixed;z-index:20;pointer-events:none;background:#161b21;border:1px solid #3a4450;border-radius:8px;padding:10px 12px;
min-width:250px;max-width:340px;box-shadow:0 8px 24px #000a;display:none;font-size:13px}#tip h4{margin:0 0 6px;font-size:15px}
#tip .big{font-size:18px;text-align:right;border-bottom:1px solid var(--line);padding-bottom:6px;margin-bottom:6px}
#tip .kv{display:flex;justify-content:space-between;color:var(--mut)}#tip .kv b{color:var(--txt);font-weight:500}
#tip .tb{margin-top:4px;display:flex;justify-content:space-between;padding:3px 8px;border-radius:4px;color:#fff;font-size:12px}
#tip .sect{margin-top:8px;padding-top:6px;border-top:1px solid var(--line);font-weight:600}
#tip ul{margin:4px 0 0;padding-left:16px;color:var(--mut)}.more{display:block;margin:14px auto;padding:8px 18px;background:var(--row);color:var(--txt);border:1px solid var(--line);border-radius:6px;cursor:pointer}
</style></head><body>
<header><h1>Cribado fase 1 · ascensión × habilidad</h1>
<p>__SUMMARY__</p></header>
<div class="bar">
<label>Ascensión <select id="fAsc"><option value="">Todas</option></select></label>
<label>Habilidad <input id="fSkill" placeholder="Buscar…" size="16"></label>
<label>Tipo <select id="fType"><option value="">Todos</option><option value="aoe">Área (AoE)</option><option value="st">Un objetivo</option><option value="proj">Proyectiles</option><option value="minion">Minions</option></select></label>
<label><input type="checkbox" id="fCorpse"> incluir cadáveres</label>
<label><input type="checkbox" id="fBest"> solo la mejor habilidad por ascensión</label>
<span class="count" id="count"></span></div>
<table><thead><tr>
<th data-k="a">Ascensión</th><th data-k="s">Habilidad</th><th class="num" data-k="boss">DPS jefe (realista)</th><th class="num" data-k="dps">DPS PoB</th>
<th class="num" data-k="life">Vida</th><th class="num" data-k="es">EE</th><th class="num" data-k="ehp">Salud ef.</th>
<th>Keystones y ascensión</th><th>Soportes</th></tr></thead><tbody id="tb"></tbody></table>
<button class="more" id="more">Mostrar más</button><div id="tip"></div>
<script>
const ROWS=__ROWS__;const IC=__ICONS__;const NODES=__NODES__;
const COL={Physical:'var(--phys)',Fire:'var(--fire)',Cold:'var(--cold)',Lightning:'var(--light)',Chaos:'var(--chaos)',BleedDPS:'var(--bleed)',PoisonDPS:'var(--poison)',IgniteDPS:'var(--ign)'};
const ES={Physical:'Físico',Fire:'Fuego',Cold:'Hielo',Lightning:'Rayo',Chaos:'Caos',BleedDPS:'Sangrado',PoisonDPS:'Veneno',IgniteDPS:'Ignición'};
const KIND={gloria:'Gloria',cadáver:'cadáveres',lluvia:'lluvia'};
const fmt=v=>v==null?'—':v>=1e6?(v/1e6).toFixed(v>=1e7?0:1)+'M':v>=1e3?(v/1e3).toFixed(v>=1e5?0:1)+'k':Math.round(v).toString();
const esc=s=>String(s).replace(/[&<>"]/g,c=>({'&':'&amp;','<':'&lt;','>':'&gt;','"':'&quot;'}[c]));
let sortK='boss',limit=200,view=[];
const asc=[...new Set(ROWS.map(r=>r.a))].sort();const sel=document.getElementById('fAsc');
asc.forEach(a=>{const o=document.createElement('option');o.value=a;o.textContent=a;sel.appendChild(o)});
function shares(r){const t=Object.assign({},r.types);const hitTot=Object.values(r.types).reduce((a,b)=>a+b,0)||1;
 const out={};const hit=r.hit||0;for(const k in t)out[k]=hit*t[k]/hitTot;for(const k in r.dot)out[k]=r.dot[k];
 const tot=Object.values(out).reduce((a,b)=>a+b,0)||1;return Object.entries(out).map(([k,v])=>[k,v/tot]).sort((a,b)=>b[1]-a[1]);}
function bar(r){return '<div class="dmgbar">'+shares(r).map(([k,f])=>`<span style="width:${(f*100).toFixed(1)}%;background:${COL[k]}"></span>`).join('')+'</div>'}
function nodeImg(id,cls){const n=NODES[id];if(!n)return'';const src=IC.icons[n.icon];if(!src)return'';return `<img class="${cls}" src="${src}" data-node="${id}" alt="">`}
function rowHtml(r,i){const p=IC.portraits[r.a];const si=r.i&&IC.icons[r.i];
 const typ=r.minion?'<span class="tag">minion</span>':r.aoe?'<span class="tag aoe">AoE</span>':'<span class="tag st">1 objetivo</span>';
 const warn=(r.kind?`<span class="tag warn" title="${esc(r.note)}">${KIND[r.kind]}</span>`:'')+(r.corpse?'<span class="tag warn">cadáver</span>':'')+(r.ehpNote?'':'');
 return `<tr><td><div class="asc">${p?`<img src="${p}" alt="">`:''}<div>${esc(r.a)}<small>${esc(r.c)}</small></div></div></td>
 <td><div class="sk">${si?`<img src="${si}" alt="">`:'<span class="ph"></span>'}<div>${esc(r.s)}${typ}${warn}<br><small class="mut">${esc(r.w||'')}${r.granted?' · nodo '+esc(r.granted):''}</small></div></div></td>
 <td class="num"><span class="dps" data-i="${i}"><b>${fmt(r.boss??r.dps)}</b>${bar(r)}</span></td><td class="num mut">${fmt(r.dps)}</td>
 <td class="num">${fmt(r.life)}</td><td class="num">${fmt(r.es)}</td><td class="num" ${r.ehpNote?`title="${esc(r.ehpNote)}"`:''}>${fmt(r.ehp)}${r.ehpNote?' *':''}</td>
 <td><div class="nodes">${r.ks.map(x=>nodeImg(x,'ks')).join('')}${r.an.map(x=>nodeImg(x,'')).join('')}</div></td>
 <td><div class="sup">${r.sup.map(([n,c])=>`<span class="c${c||0}">${esc(n)}</span>`).join('')}</div></td></tr>`}
function apply(){const a=sel.value,q=document.getElementById('fSkill').value.toLowerCase(),t=document.getElementById('fType').value;
 const corpse=document.getElementById('fCorpse').checked,best=document.getElementById('fBest').checked;
 view=ROWS.filter(r=>(!a||r.a===a)&&(!q||r.s.toLowerCase().includes(q))&&(corpse||!r.corpse)&&
  (!t||(t==='aoe'&&r.aoe&&!r.minion)||(t==='st'&&!r.aoe&&!r.minion)||(t==='proj'&&r.projT)||(t==='minion'&&r.minion)));
 const key=r=>sortK==='boss'?(r.boss??r.dps):r[sortK];
 view.sort((x,y)=>{const a=key(x),b=key(y);return typeof a==='string'?a.localeCompare(b):(b??-1)-(a??-1)});
 if(best){const seen=new Set();view=view.filter(r=>!seen.has(r.a)&&seen.add(r.a))}
 document.getElementById('count').textContent=view.length+' filas';render()}
function render(){document.getElementById('tb').innerHTML=view.slice(0,limit).map((r,i)=>rowHtml(r,i)).join('');
 document.getElementById('more').style.display=view.length>limit?'block':'none'}
document.querySelectorAll('th[data-k]').forEach(th=>th.onclick=()=>{sortK=th.dataset.k;document.querySelectorAll('th').forEach(x=>x.classList.remove('sorted'));th.classList.add('sorted');apply()});
document.querySelector('th[data-k=boss]').classList.add('sorted');
['fAsc','fSkill','fType','fCorpse','fBest'].forEach(id=>document.getElementById(id).addEventListener('input',()=>{limit=200;apply()}));
document.getElementById('more').onclick=()=>{limit+=300;render()};
const tip=document.getElementById('tip');
function tipFor(r){const kv=(k,v)=>v==null?'':`<div class="kv">${k}<b>${v}</b></div>`;
 let h=`<h4>${esc(r.s)}</h4><div class="big">${fmt(r.boss??r.dps)}</div>`;
 if(r.kind)h+=`<div class="kv">DPS jefe (pesimista – optimista)<b>${fmt(r.bossLo)} – ${fmt(r.bossHi)}</b></div><div class="kv">DPS según PoB<b>${fmt(r.dps)}</b></div><div class="mut" style="font-size:12px;margin:4px 0">${esc(r.note)}</div>`;
 h+=kv('Ataques/lanzamientos por s',r.speed!=null?r.speed.toFixed(2):null)+kv('Probabilidad de impacto crítico',r.crit!=null?r.crit.toFixed(1)+'%':null)+
  kv('Bonificación de daño crítico',r.cm!=null?Math.round((r.cm-1)*100)+'%':null)+kv('Probabilidad de golpe',r.hitc!=null?Math.round(r.hitc)+'%':null)+
  kv('Proyectiles',r.proj&&r.projT?r.proj:null)+kv('Radio de área',r.rad?(r.rad/10).toFixed(1)+' m':null)+kv('Tipo',r.minion?'minions':r.aoe?'área (AoE)':'un objetivo');
 const sh=shares(r);if(sh.length){h+='<div class="sect">Tipos de daño</div>'+sh.map(([k,f])=>`<div class="tb" style="background:linear-gradient(90deg,${COL[k]} ${(f*100).toFixed(0)}%,#2a323c ${(f*100).toFixed(0)}%)"><span>${ES[k]}</span><span>${Math.round(f*100)}%</span></div>`).join('')}
 if(r.cond)h+=`<div class="sect">Condición</div><div class="mut">${esc(r.cond)}${!r.kind&&r.cond.includes('cargas')?'. Revisado: PoB usa 0 cargas por defecto, así que este DPS no está inflado.':''}${!r.kind&&!r.cond.includes('cargas')?'. Sin corrección: revisar a mano.':''}</div>`;
 if(r.ehpNote)h+=`<div class="sect">Salud ef.</div><div class="mut">${esc(r.ehpNote)}</div>`;
 if(r.nn&&r.nn.length)h+='<div class="sect">Notables del árbol</div><ul>'+r.nn.map(x=>NODES[x]?`<li>${esc(NODES[x].dn)}</li>`:'').join('')+'</ul>';
 return h}
function nodeTip(id){const n=NODES[id];return `<h4>${esc(n.dn)}</h4><div class="mut">${n.type==='Keystone'?'Keystone':n.asc?'Ascensión · '+esc(n.asc):'Notable'}</div><ul>${(n.sd||[]).map(s=>`<li>${esc(s)}</li>`).join('')}</ul>`}
document.addEventListener('mousemove',e=>{const d=e.target.closest('.dps'),n=e.target.closest('[data-node]');
 if(d){tip.innerHTML=tipFor(view[+d.dataset.i])}else if(n){tip.innerHTML=nodeTip(n.dataset.node)}else{tip.style.display='none';return}
 tip.style.display='block';const w=tip.offsetWidth,h=tip.offsetHeight;let x=e.clientX+16,y=e.clientY+16;
 if(x+w>innerWidth)x=e.clientX-w-16;if(y+h>innerHeight)y=Math.max(8,innerHeight-h-8);tip.style.left=x+'px';tip.style.top=y+'px'});
apply();
</script></body></html>"""


def main() -> int:
    rows = build_rows()
    icons = json.loads((WEB / "icons.json").read_text())
    nodes = json.loads((WEB / "assets.json").read_text())["nodes"]
    used = {str(x) for r in rows for k in ("ks", "an", "nn") for x in r[k]}
    nodes = {k: {"dn": v["dn"], "type": v["type"], "icon": v.get("icon"), "asc": v.get("asc"), "sd": v.get("sd")}
             for k, v in nodes.items() if k in used}
    for r in rows:
        for k in ("ks", "an", "nn"):
            r[k] = [str(x) for x in r[k]]
    n_det = sum(1 for r in rows if r["speed"] is not None)
    summary = (f"{len(rows)} combinaciones con daño. Equipo estándar blanco igual para todos, gemas 20/20, sin únicos ni "
               f"soportes de linaje: sirve para filtrar candidatos, no son builds reales. «DPS jefe» corrige las habilidades "
               f"limitadas por Gloria, cadáveres o la lluvia de flechas (escenario medio: un aturdimiento fuerte cada 15 s, "
               f"0,5 cadáveres/s, jefe de 1,5 m de radio); el resto coincide con PoB. Salud ef. con * = corregida (fallo de PoB "
               f"con Grasping Wounds). Detalles de PoB en {n_det} filas. Pasa el cursor por el DPS o los iconos.")
    html = (TEMPLATE.replace("__SUMMARY__", summary)
            .replace("__ROWS__", json.dumps(rows, ensure_ascii=False, separators=(",", ":")))
            .replace("__ICONS__", json.dumps(icons, separators=(",", ":")))
            .replace("__NODES__", json.dumps(nodes, ensure_ascii=False, separators=(",", ":"))))
    (OUT / "index.html").write_text(html)
    print(f"results/screen/index.html: {len(rows)} filas, {len(html) // 1024} KB")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
