# claude-workflow-rescue

**Take any existing codebase from broken to production-ready.**

A 21-agent rescue pipeline for Claude Code that audits your codebase with real CLI tools, triages findings by severity, executes fixes in dependency order, validates everything, and ships to production.

## What makes this different

Every other workflow assumes greenfield. This one starts with your existing, possibly broken code.

**Tool-first auditing:** Phase 0 agents run actual CLI tools (tsc, ESLint, Knip, Semgrep, Playwright, Lighthouse) and parse structured JSON output. No guessing about codebase state — measured facts.

**Layered fixing:** Deterministic auto-fixes (prettier, eslint --fix, knip --fix) run BEFORE any LLM-powered changes. Safe, fast, free. Then build fixes, security fixes, feature fixes, tests — each verified before the next layer.

**Enforced gates:** Shell hooks return exit 2. The AI cannot bypass them. Build must pass before features get fixed. Security must pass before shipping.

## The pipeline

```
/audit     → 6 agents assess build, deps, security, runtime, architecture
             ← You decide: RESCUE / REWRITE / ABANDON
/triage    → 2 agents classify findings and produce fix plan
             ← You approve the fix plan
/fix       → 4 agents execute fixes (auto → build → security+features → tests)
/validate  → 5 agents independently validate quality
/ship      → 4 agents deploy, monitor, and set up growth tracking
```

**Your total interaction:** Point at codebase. Approve rescue decision. Approve fix plan. Approve deployment. Everything between is the team.

## Installation

```bash
# Clone into your existing project
git clone https://github.com/daniyalmalikoo7/claude-workflow-rescue .rescue
cp -r .rescue/.claude . && cp .rescue/CLAUDE.md . && cp .rescue/settings.json .

# Start Claude Code
claude

# Run the audit
/audit
```

## Agent roster (21 agents)

| Phase | Agents | What they do |
|-------|--------|-------------|
| 0 — Audit (6) | Build Auditor, Dependency Auditor, Security Auditor, Runtime Auditor, Architecture Auditor, Devil's Advocate | Run CLI tools, parse JSON, report facts |
| 1 — Triage (2) | Triage Analyst, Fix Planner | Classify findings, produce dependency-ordered fix plan |
| 2 — Fix (4) | Auto-Fixer, Build Fixer, Feature Fixer, Test Writer | Execute fixes layer by layer with verification |
| 3 — Validate (5) | QA Lead, Performance Engineer, Security Engineer, Accessibility Engineer, Code Reviewer | Independent quality validation |
| 4 — Ship (4) | Release Manager, Monitoring Engineer, Cost Engineer, Growth Analyst | Deploy, monitor, track |

## Requirements

- Claude Code CLI
- Node.js 18+
- The project's existing dependencies (npm install)
- Optional: Semgrep (`pip install semgrep`), Gitleaks (binary)

## Part of the claude-workflows collection

- [claude-workflow-ai-saas](https://github.com/daniyalmalikoo7/claude-workflow-ai-saas) — Greenfield AI-native SaaS (28 agents)
- [claude-workflow-devops](https://github.com/daniyalmalikoo7/claude-workflow-devops) — IaC automation (16 agents)
- **claude-workflow-rescue** — Codebase rescue (21 agents) ← you are here
- [claude-workflow-migration](https://github.com/daniyalmalikoo7/claude-workflow-migration) — Legacy modernization (19 agents)

MIT License
