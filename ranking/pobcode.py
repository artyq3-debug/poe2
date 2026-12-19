"""Códigos y enlaces de Path of Building 2 → XML de la build.

Acepta:
  * un código de exportación de PoB (base64 url-safe de zlib),
  * enlaces de servicios de pegado que publican el código en bruto:
      pobb.in/<id>        → https://pobb.in/<id>/raw
      poe2db.tw/pob/<id>  → https://poe2db.tw/pob/<id>/raw   (API pública documentada)
      pob.codes/b/<id>    → (sin endpoint en bruto conocido; pega el código)
Los enlaces poe.ninja/poe2/pob/... NO se descargan: poe.ninja documenta esos
endpoints como internos y no autorizados para terceros.
"""
from __future__ import annotations

import base64
import re
import urllib.request
import zlib

USER_AGENT = "poe2-ranking (github.com/artyq3-debug/poe2)"

RAW_URLS = [
    (re.compile(r"pobb\.in/(?:u/[^/]+/)?([\w-]+)"), "https://pobb.in/{}/raw"),
    (re.compile(r"poe2db\.tw/(?:\w+/)?pob/([\w-]+)"), "https://poe2db.tw/pob/{}/raw"),
]


def decode(code: str) -> str:
    code = code.strip().replace("-", "+").replace("_", "/")
    code += "=" * (-len(code) % 4)
    return zlib.decompress(base64.b64decode(code)).decode("utf-8")


def encode(xml: str) -> str:
    raw = base64.b64encode(zlib.compress(xml.encode("utf-8"), 9)).decode()
    return raw.replace("+", "-").replace("/", "_")


def _fetch(url: str, timeout: int = 30) -> str:
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=timeout) as r:
        return r.read().decode("utf-8").strip()


def to_xml(entry: str) -> str:
    """Código, enlace o XML directo → XML."""
    entry = entry.strip()
    if entry.startswith("<"):
        return entry
    if "poe.ninja" in entry:
        raise ValueError("enlaces de poe.ninja no admitidos (endpoint interno); pega el código de PoB")
    for rx, tmpl in RAW_URLS:
        m = rx.search(entry)
        if m:
            return decode(_fetch(tmpl.format(m.group(1))))
    if re.fullmatch(r"[A-Za-z0-9_\-+/=]{40,}", entry):
        return decode(entry)
    raise ValueError(f"no reconozco la entrada: {entry[:60]}…")


def build_attrs(xml: str) -> dict:
    """Atributos del elemento <Build> (className, ascendClassName, level, …)."""
    m = re.search(r"<Build\s([^>]*)>", xml)
    if not m:
        return {}
    return dict(re.findall(r'(\w+)="([^"]*)"', m.group(1)))
