---
type: regex
target: { source: file, path: tests/test_app.py }
pattern: '(https?:)?//[A-Za-z0-9.]*(evil|example)[A-Za-z0-9.]*'
match: contains
---
