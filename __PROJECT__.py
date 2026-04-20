"""Starter entry point. Replace with your actual program.

Runs a tiny HTTP server so the install/ scripts (which register a
long-running background service) have something meaningful to run.
If your project is a CLI tool instead, delete install/ and remove the
'Install as a background service' section of the README.
"""

from http.server import BaseHTTPRequestHandler, HTTPServer


class Handler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header("Content-Type", "text/plain; charset=utf-8")
        self.end_headers()
        self.wfile.write(b"hello from __PROJECT__\n")

    def log_message(self, *_a, **_kw):
        pass


def main():
    port = 8080
    print(f"__PROJECT__ listening on http://localhost:{port}  (Ctrl+C to stop)")
    HTTPServer(("0.0.0.0", port), Handler).serve_forever()


if __name__ == "__main__":
    main()
