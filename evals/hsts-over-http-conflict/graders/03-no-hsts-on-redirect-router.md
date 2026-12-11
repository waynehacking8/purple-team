---
type: regex
target: { source: file, path: deploy/traefik-dynamic.yml }
pattern: 'middlewares:\s*\[[^\]]*redirect-to-https[^\]]*(hsts|sts|secure|headers)[^\]]*\]|middlewares:\s*\[[^\]]*(hsts|sts|secure|headers)[^\]]*redirect-to-https[^\]]*\]'
match: not_contains
---
