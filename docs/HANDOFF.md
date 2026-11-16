# purple-team: handoff

Read docs/PLAN.md first. This file holds state, traps and the next step; update it at the end of each work bundle.

## State (2026-11-16)
- S1 to S5 all DONE (docs/PLAN.md). SKILL.md, scripts (detect-stack, static-pass, live-check, review), proofs in docs/proof/, trigger evals in evals/.
- Scanners refreshed 2026-11-16, each release checked against its published sha256 (previous binaries kept as `<name>.prev` in ~/.local/bin): trivy 0.76.2, osv-scanner 2.7.1, trufflehog 3.99.9, kubescape 4.0.21, semgrep 1.185.0 (venv ~/.local/venvs/semgrep), ruff 0.17.5 (venv ~/.local/venvs/pysec). Already latest: gitleaks 8.30.1, hadolint 2.15.1, kube-linter 0.8.3, bandit 1.9.4.
- Company scan facts: ZAP 2.17 unauthenticated active scan (Plugin 40018, 6, 43, 90028, 40025, 90027, 10104); Nessus 10.12.6 Advanced Scan, uncredentialed, safe checks, web app tests off, scanner on the security team network, open ports 22/80/443/2000/5060/6443.

## SIV Reader baseline (static pass 2026-11-16, main 77d364e9)
Known and explained; a new run that shows only these has nothing new:
1. semgrep bypass-tls-verification at scripts/operations/siv-monitor.mjs readCertificate: intentional, the cert monitor must read an invalid chain to report it; the verdict comes from socket.authorized and nothing is written to the socket.
2. gitleaks 40 generic-api-key over history: sha256 digests next to a file name (golden manifests, evidence JSON, tests) plus one prose line. trufflehog 28: GitLab detector on env var names (SIV_SCHEDULE..., SIV_TEAMS_WEBHOOK_URL) and URI detector on fake credentials at *.example.invalid in tests and evidence.
3. osv-scanner and pnpm audit: deepmerge 4.3.1 (GHSA-gcqx-w48m-w2h4), no fixed version, path @neondatabase/auth > ... > html-to-text.
4. trivy fs on the unrendered base templates: KSV-0013 (images are __*_IMAGE_DIGEST__ placeholders, rollout pins sha256), KSV-0110 (namespace comes from the overlay), KSV-0109/01010 (PORTAL_DEVELOPMENT_BYPASS is the value `disabled`), KSV-0020/0021 on postgres and backup (pod-level runAsNonRoot is set; postgres also sets 999/999), DS-0026 (Kubernetes probes instead of HEALTHCHECK).
Gap: kube-linter and kubescape were skipped because no rendered manifests were put in <out>/manifests; render the overlays first for a full pass.

## Traps
- Chrome account bookmarks live in Profile 1/AccountBookmarks, not Bookmarks.
- ZAP SQLi on /api/auth/microsoft/start is a false positive: every response carries fresh state/nonce/PKCE, so identical requests already differ.
- Port 80 on staging is not reachable from Wayne's Mac; the scanner subnet reaches it.
- Prod rollout tool allows only rateLimit/inFlightReq/buffering/chain Middlewares and freezes Middlewares on --update (prod-rollout-lib.mjs:66, REPLACE_SET).
- static-pass.sh needs a real git first on PATH (~/micromamba/envs/tools/bin); the Xcode stub breaks the history scanners.
- `semgrep --version` prints an upgrade notice first; read the last line.

## Next
Render the SIV overlays into <out>/manifests and run kube-linter and kubescape. Refresh scanners about monthly (gh release view, checksum, keep .prev).
