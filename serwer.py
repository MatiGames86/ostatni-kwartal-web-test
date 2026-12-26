#!/usr/bin/env python3
"""Serwer lokalny na macOS i Linux: python3 serwer.py"""
import functools, http.server, pathlib, webbrowser
class S(http.server.SimpleHTTPRequestHandler):
    extensions_map = {**http.server.SimpleHTTPRequestHandler.extensions_map, '.wasm': 'application/wasm', '.js': 'text/javascript', '.bin': 'application/octet-stream'}
    def end_headers(self): self.send_header('Cache-Control', 'no-cache'); super().end_headers()
s = http.server.ThreadingHTTPServer(('localhost', 8060), functools.partial(S, directory=str(pathlib.Path(__file__).parent)))
print('Gra działa pod adresem http://localhost:8060/ (Ctrl+C kończy)'); webbrowser.open('http://localhost:8060/')
try: s.serve_forever()
except KeyboardInterrupt: pass
