#!/usr/bin/env python3
"""StudEx Agent OS — one live view of every agent.

Serves, on 127.0.0.1:5060 (localhost only):
  /            dashboard: every registered agent with a real probe result
  /api/agents  JSON, same data
  /health      for the watchdog

Probes are honest about the difference between installed, configured and
responding: a binary on PATH is "installed", an HTTP 200 is "up", a Hermes
profile directory is "configured". Nothing here pretends an agent is running
because it exists.

Stdlib only. No writes. No outbound calls except localhost probes.
"""
import json
import os
import shutil
import subprocess
import threading
import time
import urllib.request
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer

HERE = os.path.dirname(os.path.abspath(__file__))
REGISTRY = os.path.join(HERE, "registry.json")
HERMES_PROFILES = os.path.expanduser("~/.hermes/profiles")
PORT = int(os.environ.get("OS_PORT", "5060"))
CACHE_TTL = 15

_lock = threading.Lock()
_cache = {"at": 0, "data": None}


def probe(agent):
    kind, target = agent["kind"], agent["probe"]
    try:
        if kind == "service":
            req = urllib.request.Request(target, headers={"User-Agent": "studex-os"})
            with urllib.request.urlopen(req, timeout=3) as r:
                return ("up", f"HTTP {r.status}")
        if kind == "binary":
            path = shutil.which(target)
            return ("installed", path) if path else ("missing", "not on PATH")
        if kind == "profile":
            path = os.path.join(HERMES_PROFILES, target)
            return ("configured", path) if os.path.isdir(path) else ("missing", path)
        if kind == "file":
            return ("present", target) if os.path.exists(target) else ("missing", target)
        if kind == "dir":
            return ("configured", target) if os.path.isdir(target) else ("missing", target)
    except Exception as exc:
        return ("down", str(exc)[:80])
    return ("unknown", "no probe")


def snapshot():
    with _lock:
        if _cache["data"] and time.time() - _cache["at"] < CACHE_TTL:
            return _cache["data"]
    with open(REGISTRY, encoding="utf-8") as fh:
        reg = json.load(fh)
    rows = []
    for a in reg["agents"]:
        state, detail = probe(a)
        rows.append({**a, "state": state, "detail": detail})
    data = {
        "generated_at": time.strftime("%Y-%m-%dT%H:%M:%S%z"),
        "count": len(rows),
        "up": sum(1 for r in rows if r["state"] in ("up", "installed", "configured", "present")),
        "agents": rows,
    }
    with _lock:
        _cache["at"], _cache["data"] = time.time(), data
    return data


COLORS = {
    "up": "#4ED27A", "installed": "#8FB8FF", "configured": "#C9A227",
    "present": "#C9A227", "down": "#E2564A", "missing": "#6E6A62", "unknown": "#6E6A62",
}

PAGE = """<!doctype html><meta charset="utf-8"><title>StudEx Agent OS</title>
<style>
 :root{color-scheme:dark}
 body{background:#0A0806;color:#EDE6D6;font:15px/1.5 -apple-system,BlinkMacSystemFont,'DM Sans',sans-serif;margin:0;padding:40px}
 h1{font-size:15px;letter-spacing:.28em;text-transform:uppercase;color:#8A8377;font-weight:600;margin:0 0 8px}
 .sub{color:#6E6A62;font-size:13px;margin-bottom:28px}
 .grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(260px,1fr));gap:12px;max-width:1200px}
 .card{border:1px solid #221D18;border-radius:10px;padding:14px 16px;background:#0F0C09}
 .name{font-size:15px;font-weight:600;display:flex;align-items:center;gap:8px}
 .dot{width:7px;height:7px;border-radius:50%;flex:none}
 .lane{font-size:11px;letter-spacing:.14em;text-transform:uppercase;color:#8A8377;margin-top:6px}
 .role{font-size:12.5px;color:#6E6A62;margin-top:6px}
 .state{font-size:11px;margin-top:10px;font-family:ui-monospace,monospace;color:#8A8377;word-break:break-all}
 table{border-collapse:collapse;margin-top:34px;font-size:12.5px;color:#8A8377}
 td{padding:5px 18px 5px 0;font-family:ui-monospace,monospace}
</style>
<h1>StudEx · Agent OS</h1>
<div class="sub">__COUNT__ agents · __UP__ responding or present · probed __AT__ · localhost only</div>
<div class="grid">__CARDS__</div>
<table>__SUMMARY__</table>
"""


def render():
    data = snapshot()
    cards = []
    for a in data["agents"]:
        c = COLORS.get(a["state"], "#6E6A62")
        cards.append(
            f'<div class="card"><div class="name"><span class="dot" style="background:{c}"></span>{a["name"]}</div>'
            f'<div class="lane">{a["lane"]}</div>'
            f'<div class="role">{a["role"]}</div>'
            f'<div class="state">{a["state"]} · {a["detail"]}</div></div>'
        )
    summary = "".join(
        f'<tr><td>{a["id"]}</td><td>{a["kind"]}</td><td style="color:{COLORS.get(a["state"], "#6E6A62")}">{a["state"]}</td></tr>'
        for a in data["agents"]
    )
    return (PAGE.replace("__CARDS__", "".join(cards))
                .replace("__SUMMARY__", summary)
                .replace("__COUNT__", str(data["count"]))
                .replace("__UP__", str(data["up"]))
                .replace("__AT__", data["generated_at"]))


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        if self.path.startswith("/api/agents"):
            body, ctype = json.dumps(snapshot(), indent=2).encode(), "application/json"
        elif self.path.startswith("/health"):
            body, ctype = b'{"ok":true}', "application/json"
        elif self.path in ("/", "/index.html"):
            body, ctype = render().encode(), "text/html; charset=utf-8"
        else:
            self.send_error(404)
            return
        self.send_response(200)
        self.send_header("Content-Type", ctype)
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)

    def log_message(self, *a):
        pass


if __name__ == "__main__":
    print(f"StudEx Agent OS → http://127.0.0.1:{PORT}  ({snapshot()['count']} agents)")
    ThreadingHTTPServer(("127.0.0.1", PORT), Handler).serve_forever()
