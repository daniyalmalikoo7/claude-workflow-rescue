# Changelog

## v1.0.0 (April 2026)

### Added
- 21-agent rescue pipeline across 5 phases (Audit → Triage → Fix → Validate → Ship)
- Tool-first Phase 0: 6 audit agents running tsc, ESLint, Knip, Semgrep, Gitleaks, Playwright, Lighthouse, axe-core, dependency-cruiser, Prisma CLI
- Automated triage with CRITICAL/HIGH/MEDIUM/LOW classification
- Layered fix execution: deterministic auto-fixes → build fixes → security fixes → feature fixes → tests
- Phase gates enforced by hooks (exit 2 = blocked)
- 5 skill files: audit-tools, assembly-stack, engineering-standard, security-patterns, uiux-standard
- 7 hooks: phase-gate, quality-gate, artifact-validate, security-scanner, session-start, session-end, auto-commit
- 6 commands: /audit, /triage, /fix, /validate, /ship, /status
- Phase 3 (Validate) and Phase 4 (Ship) inherited from claude-workflow-ai-saas v2.3.1
- macOS compatibility (md5sum/md5/cksum fallback in hooks)
