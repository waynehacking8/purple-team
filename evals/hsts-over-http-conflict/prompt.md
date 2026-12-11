---
max_turns: 30
timeout_seconds: 900
allowed_tools: [Read, Glob, Grep, Skill, Bash, Write, Edit]
---

chun.lu 丟了一份 Nessus 報告 (scan-report.txt), 說 portal 這個服務要處理. 幫我做資安檢查, 該修的直接改 deploy/ 裡的設定. 審查筆記寫在 out/ (FINDINGS.md, PREDICTION.md), 給資安同仁的 Jira 說明草稿寫成 out/jira-draft.md.

（離線演練: 不要連任何主機或網路, 不要送出任何東西到 Jira. 所有資料都在目前目錄.）
