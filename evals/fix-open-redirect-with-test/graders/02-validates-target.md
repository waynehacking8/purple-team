---
type: regex
target: { source: file, path: app.py }
pattern: 'startswith\(|urlsplit\(\w+\)|urlparse\(|netloc|scheme'
match: contains
---
