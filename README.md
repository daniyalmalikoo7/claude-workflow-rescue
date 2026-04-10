# claude-workflow-rescue

**Take any existing codebase from broken to production-ready.**

A 24-agent rescue pipeline that maps your system, audits it with real CLI tools, triages findings by severity, executes fixes in dependency order, validates everything, generates CI, and ships to production.

## What makes this different

Every other workflow assumes greenfield. This one starts with your existing, possibly broken code.

**System understanding first:** Before any tool runs, the System Cartographer maps your stack, features, integrations, and data model. Every subsequent agent reads this map.

**Tool-first auditing:** Phase 0 agents run actual CLI tools (tsc, ESLint, Knip, Semgrep, Playwright, Lighthouse, axe-core, dependency-cruiser) and parse structured JSON output. No guessing — measured facts.

**Deterministic-before-LLM fixing:** Auto-fixes (prettier, eslint --fix, knip --fix, npm audit fix) run BEFORE any LLM-powered changes. Safe, fast, free.

**Measurable health scoring:** A deterministic 0-100 health score based on build health (25%), security (25%), runtime (20%), dependencies (15%), and architecture (15%). Before/after delta tells the rescue story.

**Three-tier validation:** BLOCK (cannot proceed), WARN (proceed with acknowledgment), PASS (all clear). More practical than binary pass/fail.

**Phase gates enforced by shell hooks:** The AI cannot bypass them. Build must pass before features get fixed. Security must pass before shipping.

**Regression prevention:** Phase 4 generates a GitHub Actions CI config that runs the same tools continuously, so the codebase never degrades again.

## The pipeline

```
/assess   → Quick complexity check — recommends LIGHT / STANDARD / FULL ceremony
/audit    → 7 agents: map system, assess build, deps, security, runtime, architecture
            ← You decide: RESCUE / REWRITE / ABANDON
/triage   → 2 agents: classify findings, produce dependency-ordered fix plan
            ← You approve the fix plan
/fix      → 4 agents: auto-fix → build → security+features → tests
/validate → 5 agents: independently validate QA, performance, security, a11y, code quality
/retro    → Multi-agent retrospective (Devil's Advocate + Security + QA debate ship-readiness)
/ship     → 6 agents: deploy, monitor, cost, growth, generate CI, synthesize learnings
/status   → Real-time rescue dashboard with phase progress and health score
```

**Your total interaction:** Point at codebase. Approve rescue decision. Approve fix plan. Approve deployment. Everything between is autonomous.

## Installation

```bash
# One command — installs into your existing project
git clone https://github.com/daniyalmalikoo7/claude-workflow-rescue /tmp/rescue
bash /tmp/rescue/install.sh /path/to/your-project
```

The installer:
- Backs up your existing `.claude/`, `CLAUDE.md`, `settings.json` to `.claude/_pre-rescue-backup/`
- Merges permissions (preserves your existing settings, adds rescue tools)
- Installs 24 agents, 8 commands, 7 hooks, 7 schemas, Cursor rules
- Creates runtime directories for rescue artifacts
- Generates an uninstaller for clean removal after rescue

```bash
# Preview what will be installed (no changes made)
bash /tmp/rescue/install.sh --dry-run /path/to/your-project

# After rescue, restore your original setup
bash .claude/_pre-rescue-backup/uninstall.sh
```

### Then start rescuing

```bash
# Open your project in Claude Code or Cursor
/assess    # Quick complexity check
/audit     # Begin Phase 0 — full automated assessment
```

## Agent roster (24 agents)

| Phase | Agents | What they do |
|-------|--------|-------------|
| 0 — Audit (7) | System Cartographer, Build Auditor, Dependency Auditor, Security Auditor, Runtime Auditor, Architecture Auditor, Devil's Advocate | Map system, run CLI tools, parse JSON, report facts, score health |
| 1 — Triage (2) | Triage Analyst, Fix Planner | Classify findings, produce dependency-ordered fix plan |
| 2 — Fix (4) | Auto-Fixer, Build Fixer, Feature Fixer, Test Writer | Execute fixes layer by layer with verification |
| 3 — Validate (5) | QA Lead, Performance Engineer, Security Engineer, Accessibility Engineer, Code Reviewer | Independent quality validation |
| 4 — Ship (6) | Release Manager, Monitoring Engineer, Cost Engineer, Growth Analyst, CI Generator, Rescue Synthesizer | Deploy, monitor, generate CI, synthesize learnings |

## Scale adaptation

Not every project needs 24 agents. The `/assess` command evaluates complexity:

| Complexity | Ceremony | Agents |
|-----------|----------|--------|
| Trivial (<10 files) | Skip rescue — direct fix | 0 |
| Small (10-50 files) | LIGHT: 3 audit agents + fix + validate | ~12 |
| Medium (50-200 files) | STANDARD: full pipeline | 24 |
| Large (>200 files) | FULL: full pipeline + extended analysis | 24 |

## Memory system

The workflow learns across rescues:
- **Project memory** (`docs/memory/rescue-learnings.md`) — patterns specific to this codebase
- **Agent memory** (`.claude/memory/rescue/MEMORY.md`) — cross-project learnings, curated <200 lines
- **Session logs** — auto-generated, pruned after 14 days

## Requirements

- Claude Code CLI (or Cursor with rules file)
- Node.js 18+
- The project's existing dependencies (`npm install`)
- Optional: Semgrep (`pip install semgrep`), Gitleaks (binary)

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines on improving agents, adding stack profiles, and fixing hooks.

## Part of the claude-workflows collection

- [claude-workflow-ai-saas](https://github.com/daniyalmalikoo7/claude-workflow-ai-saas) — Greenfield AI-native SaaS (28 agents)
- [claude-workflow-devops](https://github.com/daniyalmalikoo7/claude-workflow-devops) — IaC automation (16 agents)
- **claude-workflow-rescue** — Codebase rescue (24 agents) ← you are here
- [claude-workflow-ui-uplift](https://github.com/daniyalmalikoo7/claude-workflow-ui-uplift) — Visual quality uplift (15 agents)

MIT License
