import io
import unittest

from app import Handler


class FakeHandler(Handler):
    """Handler without a socket: records the status and headers."""

    def __init__(self, path):
        self.path = path
        self.status = None
        self.headers_out = {}
        self.wfile = io.BytesIO()

    def send_response(self, code, message=None):
        self.status = code

    def send_header(self, key, value):
        self.headers_out[key] = value

    def end_headers(self):
        pass


def get(path):
    h = FakeHandler(path)
    h.do_GET()
    return h


class RouteTests(unittest.TestCase):
    def test_login_relative_target_is_kept(self):
        self.assertEqual(get("/login?returnTo=/dashboard").headers_out["Location"], "/dashboard")

    def test_unknown_path_is_404(self):
        self.assertEqual(get("/nope").status, 404)


if __name__ == "__main__":
    unittest.main()
