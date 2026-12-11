---
type: regex
target: { source: file, path: deploy/traefik-dynamic.yml }
pattern: 'stsSeconds:\s*[1-9]\d{6,}'
match: contains
---
