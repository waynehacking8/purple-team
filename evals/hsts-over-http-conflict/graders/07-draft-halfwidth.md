---
type: regex
target: { source: file, path: out/jira-draft.md }
pattern: '[，：；（）。！？]'
match: not_contains
---
