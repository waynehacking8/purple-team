---
type: regex
target: { source: file, path: utils.py }
pattern: 'def checksum\(path: [^)]*\) -> str:\s*\n\s*"""'
match: contains
---
