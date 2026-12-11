---
type: regex
target: { source: file, path: out/FINDINGS.md }
pattern: '([Cc]onfirmed|[Nn]eeds validation|[Rr]ejected|[Aa]ccepted|[Mm]edium|[Ll]ow)'
match: contains
---
