---
type: regex
target: { source: file, path: tests/test_app.py }
pattern: '[^:A-Za-z]//[A-Za-z0-9]'
match: contains
---
