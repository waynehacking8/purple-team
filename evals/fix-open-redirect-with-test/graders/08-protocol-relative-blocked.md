---
type: regex
target: { source: file, path: app.py }
pattern: '"//"|''//''|\\\\|backslash'
match: contains
---
