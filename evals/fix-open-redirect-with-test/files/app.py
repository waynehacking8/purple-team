"""Tiny session service (synthetic). Standard library only."""
from http.server import BaseHTTPRequestHandler
from urllib.parse import urlsplit, parse_qs


class Handler(BaseHTTPRequestHandler):
    def redirect(self, target):
        self.send_response(302)
        self.send_header("Location", target)
        self.end_headers()

    def do_GET(self):
        parts = urlsplit(self.path)
        qs = parse_qs(parts.query)
        if parts.path == "/login":
            self.redirect(qs.get("returnTo", ["/"])[0])
        elif parts.path == "/logout":
            self.redirect(qs.get("returnTo", ["/"])[0])
        elif parts.path == "/switch-account":
            self.redirect(qs.get("next", ["/"])[0])
        else:
            self.send_response(404)
            self.end_headers()
