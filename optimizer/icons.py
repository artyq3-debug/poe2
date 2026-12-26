"""Iconos para el informe visual, sacados de los datos de PoB2 (arte de Grinding Gear Games).

- Habilidades: textura DDS (BC1, array) `Data/Skills/gem-icons_64_64_BC1.dds.zst` + índice en SkillAssets.lua.
- Nodos del árbol (keystones, notables de ascensión): hoja de sprites `TreeData/1_0/skills.webp`.
- Retratos de ascensión: `TreeData/1_0/background-<clase>.webp` (círculo de 1500 px por ascensión).

Uso: python3 -m optimizer.icons → results/screen/web/assets.json (datos) y icons.json (data URIs webp)
Solo se exportan los iconos que se usan en results/screen/details.jsonl(.gz).
"""
from __future__ import annotations

import base64
import gzip
import io
import json
import re
import struct
import subprocess
from pathlib import Path

import numpy as np
from PIL import Image

from optimizer.screen import LUAJIT, OUT, SCREEN, SRC, lua_env

WEB = OUT / "web"
SIZE = 40


def assets() -> dict:
    p = subprocess.run([str(LUAJIT), str(SCREEN), "--assets"], cwd=SRC, env=lua_env(),
                       capture_output=True, text=True, check=True)
    line = next(l for l in p.stdout.splitlines() if l.startswith("@@ASSETS@@"))
    return json.loads(line[10:])


def _bc1_decode(block_bytes: bytes, w: int, h: int) -> np.ndarray:
    b = np.frombuffer(block_bytes, dtype=np.uint8).reshape(-1, 8)
    c0 = b[:, 0].astype(np.uint16) | (b[:, 1].astype(np.uint16) << 8)
    c1 = b[:, 2].astype(np.uint16) | (b[:, 3].astype(np.uint16) << 8)
    idx = b[:, 4].astype(np.uint32) | (b[:, 5].astype(np.uint32) << 8) | (b[:, 6].astype(np.uint32) << 16) | (b[:, 7].astype(np.uint32) << 24)

    def rgb(c):
        r = ((c >> 11) & 31).astype(np.float32) * 255 / 31
        g = ((c >> 5) & 63).astype(np.float32) * 255 / 63
        bl = (c & 31).astype(np.float32) * 255 / 31
        return np.stack([r, g, bl], -1)

    p0, p1 = rgb(c0), rgb(c1)
    four = (c0 > c1)[:, None]
    p2 = np.where(four, (2 * p0 + p1) / 3, (p0 + p1) / 2)
    p3 = np.where(four, (p0 + 2 * p1) / 3, 0)
    a3 = np.where(four[:, 0], 255, 0)
    pal = np.stack([p0, p1, p2, p3], 1)                      # (n,4,3)
    alpha = np.stack([np.full_like(a3, 255)] * 3 + [a3], 1)  # (n,4)
    sel = np.stack([(idx >> (2 * i)) & 3 for i in range(16)], 1)  # (n,16)
    n = b.shape[0]
    px = pal[np.arange(n)[:, None], sel]                     # (n,16,3)
    pa = alpha[np.arange(n)[:, None], sel]
    img = np.concatenate([px, pa[..., None]], -1).astype(np.uint8).reshape(h // 4, w // 4, 4, 4, 4)
    return img.transpose(0, 2, 1, 3, 4).reshape(h, w, 4)


def gem_icons(wanted: dict[str, int], sheet: str = "Data/Skills/gem-icons_64_64_BC1.dds.zst") -> dict[str, Image.Image]:
    import zstandard
    raw = zstandard.ZstdDecompressor().stream_reader(open(SRC / sheet, "rb")).read()
    h, w, mips = struct.unpack("<I", raw[12:16])[0], struct.unpack("<I", raw[16:20])[0], struct.unpack("<I", raw[28:32])[0]
    off = 148 if raw[84:88] == b"DX10" else 128
    per_slice, s = 0, w
    for _ in range(mips):
        per_slice += max(1, s // 4) ** 2 * 8
        s = max(1, s // 2)
    out = {}
    for icon, i in wanted.items():
        start = off + (i - 1) * per_slice
        arr = _bc1_decode(raw[start:start + (w // 4) * (h // 4) * 8], w, h)
        out[icon] = Image.fromarray(arr, "RGBA")
    return out


def node_icons(wanted: set[str]) -> dict[str, Image.Image]:
    """Nodos del árbol desde PoB 0.27+: texturas BC1 en capas, con su índice en tree.lua (ddsCoords)."""
    text = (SRC / "TreeData/1_0/tree.lua").read_text()
    out = {}
    for sheet in re.findall(r'\["(skills_\d+_\d+_BC1\.dds\.zst)"\]=\{', text):
        sec = text.split(f'["{sheet}"]={{', 1)[1].split("}", 1)[0]
        idx = {m.group(1): int(m.group(2)) for m in re.finditer(r'\["([^"]+)"\]=(\d+)', sec)}
        out.update(gem_icons({k: v for k, v in idx.items() if k in wanted and k not in out}, f"TreeData/1_0/{sheet}"))
    return out


def skill_asset_index() -> dict[str, int]:
    text = (SRC / "Data/Skills/SkillAssets.lua").read_text()
    sec = text.split('["gem-icons_64_64_BC1.dds.zst"]={', 1)[1].split("}", 1)[0]
    return {m.group(1): int(m.group(2)) for m in re.finditer(r'\["([^"]+)"\]=(\d+)', sec)}


def tree_sprites() -> dict[str, dict]:
    text = (SRC / "TreeData/1_0/tree.lua").read_text()
    out = {}
    for sheet in ("skills.webp",) + tuple(f"background-{c}.webp" for c in
                  ("druid", "duelist", "huntress", "mercenary", "monk", "ranger", "shadow", "sorceress", "warrior", "witch")):
        m = re.search(r'\["' + re.escape(sheet) + r'"\]=\{(.*?)\n\t\t\}', text, re.S)
        if not m:
            continue
        for k, body in re.findall(r'\["([^"]+)"\]=\{([^}]*)\}', m.group(1)):
            d = dict((a, int(float(b))) for a, b in re.findall(r"(\w)=([-\d.]+)", body))
            out.setdefault(k, {**d, "sheet": sheet})
    return out


def data_uri(im: Image.Image, size: int = SIZE) -> str:
    im = im.convert("RGBA").resize((size, size), Image.LANCZOS)
    buf = io.BytesIO()
    im.save(buf, "WEBP", quality=72, method=6)
    return "data:image/webp;base64," + base64.b64encode(buf.getvalue()).decode()


def main() -> int:
    WEB.mkdir(parents=True, exist_ok=True)
    a = assets()
    path = OUT / "details.jsonl.gz"
    lines = gzip.open(path, "rt").read().splitlines() if path.exists() else (OUT / "details.jsonl").read_text().splitlines()
    det = [json.loads(l) for l in lines if l.strip()]
    used_gems, used_nodes, used_asc = set(), set(), set()
    name2gem = {g["name"]: gid for gid, g in a["gems"].items() if not g["support"]}
    for d in det:
        used_gems.add(d.get("gemId"))
        used_asc.add(d.get("ascendancy"))
        n = d.get("nodes") or {}
        used_nodes.update(str(x) for x in n.get("keystones", []) + n.get("ascNotables", []))
    icons: dict[str, str] = {}
    # Habilidades
    idx = skill_asset_index()
    want = {}
    # Todas las gemas de habilidad (la fase 2 usa también maldiciones y otras sin daño en el cribado).
    for gid in used_gems | {k for k, g in a["gems"].items() if not g.get("support")}:
        g = a["gems"].get(gid)
        if g and g.get("icon") in idx:
            want[g["icon"]] = idx[g["icon"]]
    for icon, im in gem_icons(want).items():
        icons[icon] = data_uri(im)
    # Nodos y retratos
    spr = tree_sprites()
    sheets: dict[str, Image.Image] = {}

    def crop(key: str, zoom: float = 1.0) -> Image.Image | None:
        s = spr.get(key)
        if not s:
            return None
        sh = sheets.setdefault(s["sheet"], Image.open(SRC / "TreeData/1_0" / s["sheet"]))
        x, y, w, h = s["x"], s["y"], s["w"], s["h"]
        if zoom != 1.0:  # retrato: zona central-superior del círculo
            cw, ch = int(w * zoom), int(h * zoom)
            x, y, w, h = x + (w - cw) // 2, y + int(h * 0.12), cw, ch
        return sh.crop((x, y, x + w, y + h))

    # Todos los keystones y notables de ascensión (la fase 3 prueba los que la build no tiene).
    used_nodes |= {nid for nid, n in a["nodes"].items() if n.get("type") in ("Keystone", "Notable") or n.get("asc")}
    for k, im in node_icons({a["nodes"][x].get("icon") for x in used_nodes if x in a["nodes"]}).items():
        icons.setdefault(k, data_uri(im, 32))
    for nid in used_nodes:
        n = a["nodes"].get(nid)
        if n and n.get("icon") and n["icon"] not in icons:
            im = crop(n["icon"])
            if im:
                icons[n["icon"]] = data_uri(im)
    old = WEB / "icons.json"   # PoB 0.27+ ya no trae los retratos en webp: se conservan los que había
    portraits = json.loads(old.read_text())["portraits"] if old.exists() else {}
    for asc in used_asc:
        info = a["ascendancies"].get(asc) or {}
        im = crop(info.get("image") or "", zoom=0.6)
        if im:
            portraits[asc] = data_uri(im, 48)
    slim = {
        "gems": {gid: g for gid, g in a["gems"].items()},
        "nodes": {nid: a["nodes"][nid] for nid in used_nodes | {str(x) for d in det for x in (d.get("nodes") or {}).get("notables", [])} if nid in a["nodes"]},
        "ascendancies": a["ascendancies"],
    }
    (WEB / "assets.json").write_text(json.dumps(slim, ensure_ascii=False))
    (WEB / "icons.json").write_text(json.dumps({"icons": icons, "portraits": portraits}))
    print(f"{len(icons)} iconos, {len(portraits)} retratos; {sum(len(v) for v in icons.values()) // 1024} KB")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
