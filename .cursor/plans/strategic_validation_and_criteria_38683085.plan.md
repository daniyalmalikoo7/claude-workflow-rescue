---
name: Strategic Validation and Criteria
overview: Cross-references the evaluation report against the SDLC master plan to validate alignment, identify gaps the plan doesn't address, define the exact "surpasses BMAD / Anthropic-shippable" criteria per dimension, and produce a dependency-ordered todo sequence for rescue v2.0.
todos:
  - id: L0a-health-score
    content: Formalize health score as deterministic algorithm in devils-advocate.md + health-score.sh
    status: completed
  - id: L0b-phase-json
    content: "Make phase.json functional: all commands write state, all hooks read state, /status displays it"
    status: completed
  - id: L0c-fix-hooks
    content: "Fix hook bugs: session-start MD5CMD dead code, phase-gate alignment with CLAUDE.md, artifact-validate regex, Semgrep config drift"
    status: completed
  - id: L1a-system-cartographer
    content: Build System Cartographer Agent (Phase 0, Step 0) with stack detection, feature inventory, integration list, mermaid diagram
    status: completed
  - id: L1b-stack-profiles
    content: Create parameterized stack profiles so agents read buildCommand/lintCommand from 00-stack-profile.json instead of hardcoded npm
    status: completed
  - id: L2a-artifact-schemas
    content: Define JSON Schema per artifact type, upgrade artifact-validate.sh to three-tier BLOCK/WARN/PASS validation
    status: completed
  - id: L2b-context-injection
    content: Add auto-load context sections to each command .md so phases inject previous phase summaries
    status: completed
  - id: L2c-rescue-summary
    content: Add rescue summary synthesis step at end of Phase 4 producing technical + non-technical handoff docs
    status: completed
  - id: L3a-npm-package
    content: Create @claude-workflows/cli and @claude-workflows/rescue npm packages with installer
    status: pending
  - id: L3b-cursor-support
    content: Generate .cursor/rules/ files from agent sources for Cursor IDE support
    status: completed
  - id: L3c-modular-install
    content: Support --phase flag for installing audit-only, validate-only, or full pipeline
    status: pending
  - id: L4a-eval-pipeline
    content: Create 3 fixture codebases (broken-types, security-holes, stale-deps) with expected outputs and test runner
    status: completed
  - id: L4b-ci-self
    content: "GitHub Actions workflow for rescue repo: eval pipeline + shellcheck on hooks + agent file validation"
    status: completed
  - id: L4c-ci-generation
    content: Add CI generator agent in Phase 4 that produces .github/workflows/quality-gate.yml for rescued codebases
    status: completed
  - id: L5a-project-memory
    content: Post-rescue synthesis of docs/memory/rescue-learnings.md, auto-loaded on next rescue of same project
    status: completed
  - id: L5b-agent-memory
    content: Cross-project .claude/memory/rescue/MEMORY.md under 200 lines with session logs and curation
    status: completed
  - id: L5c-scale-adapt
    content: "Add /assess command: Trivial/Small/Medium/Large complexity routing that skips unnecessary phases"
    status: completed
  - id: L6a-community-infra
    content: "CONTRIBUTING.md + issue templates (bug report, feature request)"
    status: completed
  - id: L6b-docs-site
    content: Documentation site with tutorials and getting-started guide
    status: pending
  - id: L6c-discord-content
    content: Discord community + content pipeline (before/after rescue stories)
    status: pending
  - id: live-test-proposalpilot
    content: Run full 5-phase rescue on ProposalPilot to validate v2.0 agents, hooks, schemas in a real rescue
    status: pending
  - id: fix-workflow-bugs
    content: Fix all bugs discovered during ProposalPilot rescue (agent output issues, hook failures, schema mismatches)
    status: pending
  - id: strategic-recommendations
    content: "v2.1: Update rescue-synthesizer.md to produce Strategic Roadmap section — improvement opportunities, AI/MCP enhancement opportunities, ecosystem workflow recommendations, technical debt roadmap"
    status: pending
  - id: populate-memory
    content: First real data in memory system from ProposalPilot rescue (session logs + curated MEMORY.md)
    status: pending
  - id: before-after-readme
    content: Update README with real before/after health score and screenshots from ProposalPilot rescue
    status: pending
  - id: python-stack-profile
    content: Add Python/Django stack profile to prove multi-stack architecture works
    status: pending
  - id: npm-distribution
    content: "Build npx claude-workflows install rescue installer with interactive prompts"
    status: pending
  - id: docs-site
    content: Documentation site with getting-started tutorial and rescue walkthrough
    status: pending
  - id: external-validation
    content: 5+ external developers use rescue on their codebases, collect feedback
    status: pending
  - id: content-pipeline
    content: 5+ LinkedIn posts with real screenshots from ProposalPilot rescue
    status: pending
isProject: false
---

# Strategic Validation: Evaluation Report vs. SDLC Plan vs. Anthropic-Ship Criteria

---

## Part 1: Alignment Matrix --- What the SDLC Plan Already Solves

The SDLC plan is comprehensive. Most evaluation report findings map to a section the plan already addresses. The question is: **does the plan's solution actually close the gap for rescue specifically, or is it a future-state aspiration that doesn't help rescue v2.0?**

### Gaps the SDLC Plan Addresses (with varying maturity)

| Evaluation Finding | SDLC Plan Section | Plan Maturity | v2.0 Status |
|---|---|---|---|
| No stack detection | Not explicitly addressed | Gap in plan | **RESOLVED** --- System Cartographer agent + stack profiles (`node-typescript.json`). Architecture supports multi-stack; only Node/TS implemented |
| No system understanding before audit | Q4: System Cartographer recommendation | Evaluation-only | **RESOLVED** --- System Cartographer is Phase 0 Step 0. Produces system map, stack profile, feature inventory, mermaid diagram |
| No npm distribution | Distribution & Platform Architecture section | Designed, not built | **DEFERRED to v3.0** --- focus on quality validation before wrapping in distribution |
| No cross-IDE support | Cross-IDE Support table | Designed, not built | **PARTIAL** --- Cursor rules (`.cursor/rules/rescue.mdc`) created. Codex/VS Code/Gemini deferred |
| No scale adaptation | Scale Adaptation Architecture section | Designed, not built | **RESOLVED** --- `/assess` command with Trivial/Small/Medium/Large routing |
| Dead phase.json | Context Engineering Architecture section | Partially designed | **RESOLVED** --- phase.json read/written by all 8 commands + relevant hooks. `/status` displays it |
| No agent memory | Context Engineering Architecture > "Not In Scope" | Explicitly deferred | **RESOLVED** --- Two-tier memory: `.claude/memory/rescue/MEMORY.md` (cross-project, <200 lines) + `docs/memory/sessions/` (project-specific session logs). Needs real data from first rescue |
| No party mode | Competitive Positioning > deferred | Acknowledged gap | **RESOLVED** --- `/retro` command brings Devil's Advocate + Security Engineer + QA Lead into one conversation |
| No eval pipeline | Not in SDLC plan | Gap in plan | **RESOLVED** --- `tests/eval-runner.sh` + 3 fixture codebases + GitHub Actions CI (4 jobs) |
| No CI generation post-rescue | Not in SDLC plan | Gap in plan | **RESOLVED** --- CI Generator agent in Phase 4 produces `.github/workflows/quality-gate.yml` |
| No multi-stack support | Domain Adaptation table | Gap in plan | **ARCHITECTURE BUILT** --- Stack profile system works. Only Node/TS profile implemented. Python/Go profiles deferred to v3.0 |
| No docs site | Platform Infrastructure table | Acknowledged gap | **DEFERRED** --- README rewritten for v2.0, BUILD_GUIDE.md serves as technical docs. Dedicated site deferred |
| No community | Platform Infrastructure table | Gap in plan | **PARTIAL** --- CONTRIBUTING.md + issue templates (bug report, feature request). Discord + content pipeline deferred |
| No cost tracking per rescue | Not in SDLC plan | Gap in plan | **PARTIAL** --- Cost Engineer agent exists. Per-agent token counting requires Claude Code API integration not yet available |

### Summary: Gaps Remaining After v2.0

Of the original 5 unaddressed gaps, 3 are now resolved and 2 remain:

1. ~~Eval pipeline / self-testing~~ --- **RESOLVED** (eval-runner.sh + fixtures + CI)
2. ~~CI generation post-rescue~~ --- **RESOLVED** (CI Generator agent)
3. **Multi-stack rescue profiles** --- architecture built, only Node/TS implemented. Python profile is the next proof point
4. ~~Community infrastructure~~ --- **PARTIALLY RESOLVED** (CONTRIBUTING.md + issue templates). Discord + content pipeline still needed
5. ~~Memory system for rescue~~ --- **RESOLVED** (two-tier memory). Needs real data from first rescue

---

## Part 2: The SDLC Plan's Rescue Adaptation vs. Evaluation Reality

The SDLC plan's Domain Adaptation table says rescue has 21 agents with "Tool-first agents (tsc, ESLint, Knip, Semgrep) parse JSON output" as the key innovation. But the plan's Phase 0 for ai-saas has 7 agents (Domain Researcher, Business Strategist, Product Expert, Business Analyst, Due Diligence Engineer, Long-Term Strategic Planner, Devil's Advocate) while rescue's Phase 0 has 6 agents (Build Auditor, Dependency Auditor, Security Auditor, Runtime Auditor, Architecture Auditor, Devil's Advocate).

**The critical mismatch**: The SDLC plan's Phase 0 principle is "The 60% that separates companies that build the right thing." But rescue's Phase 0 skips the "understanding" step entirely. Rescue has no equivalent of:
- **Domain Researcher** (what does this codebase do? who uses it?)
- **Business Analyst** (what are the non-functional requirements? what's the SLA?)
- **Product Expert** (which features matter? which are dead code?)

The evaluation report's recommendation for a **System Cartographer** fills this gap. But the SDLC plan doesn't include it in the rescue adaptation --- it only appears in the evaluation report. **This needs to be added to the plan.**

---

## Part 3: Anthropic-Shippable Criteria (Non-Negotiable)

An Anthropic principal engineer evaluating this for internal or external release would apply these standards. Each criterion maps to a dimension, has a binary pass/fail gate, and a specific deliverable.

### Criteria 1: Stack-Agnostic Detection (Architecture)
- **Gate**: The workflow must detect the primary language/framework/package manager before running any tool
- **Test**: Point rescue at a Python/Django project. It should NOT run `npx tsc`. It should detect Python, load `mypy`/`ruff`/`bandit` profiles, and produce meaningful audit reports
- **Deliverable**: Stack Detection Agent + stack profile skill files for Node/TS, Python, Go (minimum 3)
- **v1.0 score**: 0/10. Hardcoded to Node.js
- **v2.0 score**: 7/10. System Cartographer + stack profile architecture built. Node/TS profile implemented. Python/Go profiles needed
- **BMAD comparison**: BMAD uses `project-context.md` (manual/auto-generated). Our approach (auto-detection + tool profile loading) surpasses BMAD for Node/TS

### Criteria 2: Structured Output Validation (AI Pipeline)
- **Gate**: Every agent artifact must be validated against a schema before being accepted
- **Test**: An agent that produces a malformed audit report (missing Summary section, wrong severity categories) should be caught and rejected automatically
- **Deliverable**: JSON Schema or Zod schema per artifact type, validation in `artifact-validate.sh` upgraded from regex to schema validation
- **v1.0 score**: 2/10. `artifact-validate.sh` uses `grep` for substring matching
- **v2.0 score**: 8/10. 7 JSON schemas + three-tier BLOCK/WARN/PASS validation in artifact-validate.sh
- **BMAD comparison**: BMAD validates workflow steps via frontmatter state tracking. Our schema validation of every artifact surpasses BMAD

### Criteria 3: Eval Pipeline with Regression Detection (Testing)
- **Gate**: The workflow must have a test suite that runs against known-broken codebases and verifies output quality
- **Test**: A CI pipeline that runs rescue against 3 fixture codebases (one with type errors, one with security holes, one with stale deps) and asserts: correct findings detected, correct severity assigned, correct fix ordering
- **Deliverable**: `tests/eval/` directory with fixture repos, expected outputs, and a test runner
- **v1.0 score**: 0/10
- **v2.0 score**: 7/10. eval-runner.sh + 3 fixture codebases + GitHub Actions CI. Needs real rescue execution tests for full coverage
- **BMAD comparison**: BMAD has lint scripts for agent building. Our eval pipeline surpasses BMAD significantly

### Criteria 4: npm Distribution with Cross-IDE Support (Distribution)
- **Gate**: `npx claude-workflows install rescue` must work from scratch in under 60 seconds
- **Test**: Fresh directory, run the installer, select Claude Code + Cursor, verify all files are placed correctly
- **Deliverable**: `@claude-workflows/cli` npm package + `@claude-workflows/rescue` module
- **v1.0 score**: 1/10
- **v2.0 score**: 5/10. Cursor support + bash installer (`install.sh`) with backup/restore, merge, dry-run, uninstaller. npm/npx wrapping deferred to v3.0
- **BMAD comparison**: BMAD has `npx bmad-method install`. We now have `bash install.sh` with superior backup/merge/uninstall UX. npx wrapping is the next step

### Criteria 5: Context Persistence and Memory (AI Pipeline)
- **Gate**: The workflow must persist learnings across rescue sessions and across different projects
- **Test**: Run rescue on Project A. Run rescue on Project B (same stack). Verify that Project B's rescue benefits from patterns learned on Project A
- **Deliverable**: `docs/memory/rescue-learnings.md` (project-specific) + `.claude/memory/rescue-agent/MEMORY.md` (cross-project, under 200 lines)
- **v1.0 score**: 0/10
- **v2.0 score**: 8/10. Two-tier memory built: cross-project MEMORY.md (<200 lines) + project-specific session logs via session-end.sh. Template data --- needs first real rescue to populate
- **BMAD comparison**: BMAD's sanctum is more complex (6 core files, PULSE curation). Our system is lighter but functional. Cross-project test pending

### Criteria 6: Cost Tracking and Token Budget (AI Pipeline)
- **Gate**: Every rescue must report: total tokens consumed, estimated cost, tokens per phase, tokens per agent
- **Test**: After rescue completes, `docs/reports/cost-report.md` exists with per-phase and per-agent token counts
- **Deliverable**: Token counting hook that wraps every agent invocation + cost-report agent in Phase 4
- **v1.0 score**: 0/10
- **v2.0 score**: 4/10. Cost Engineer agent exists in Phase 4. Per-agent token counting requires Claude Code API integration not currently available in markdown workflows
- **BMAD comparison**: BMAD doesn't track this either. This remains a **differentiator** once API support exists

### Criteria 7: System Understanding Before Audit (Architecture)
- **Gate**: Phase 0 must produce a system map before running any audit tool
- **Test**: Point rescue at an unknown codebase. Verify `docs/audit/00-system-map.md` exists with: tech stack, feature inventory, integration list, data model summary, API surface map
- **Deliverable**: System Cartographer Agent as Phase 0, Step 0
- **v1.0 score**: 0/10
- **v2.0 score**: 9/10. System Cartographer (150 lines) produces stack detection, feature inventory, integration map, data model, mermaid diagram, and 00-stack-profile.json
- **BMAD comparison**: BMAD has `generate-project-context` workflow. Our System Cartographer is more comprehensive with auto-detection + visual diagrams

### Criteria 8: Three-Tier Artifact Validation (Architecture)
- **Gate**: Every phase gate must use BLOCK/WARN/PASS, not binary pass/fail
- **Test**: A rescue where one audit report has a minor formatting issue should WARN (proceed with acknowledgment), not BLOCK
- **Deliverable**: Upgrade `phase-gate.sh` and `artifact-validate.sh` to three-tier system, surface warnings to user
- **v1.0 score**: 3/10 (hooks had `exit 2` BLOCK and `echo WARN` but no formal tier system)
- **v2.0 score**: 9/10. Full three-tier BLOCK/WARN/PASS in artifact-validate.sh (9 references) and phase-gate.sh. Schema-backed validation
- **BMAD comparison**: BMAD doesn't have this. **Differentiator** --- achieved

### Criteria 9: Documentation Site (Documentation)
- **Gate**: A docs site must exist with: getting-started tutorial, rescue walkthrough (before/after), architecture explanation, agent reference
- **Test**: A developer unfamiliar with the system can complete a rescue by following the docs, without reading agent source files
- **Deliverable**: Static site (Starlight/Astro or similar) deployed at `docs.claude-workflows.dev` or equivalent
- **v1.0 score**: 2/10
- **v2.0 score**: 4/10. README rewritten (109 lines), CONTRIBUTING.md, BUILD_GUIDE.md (354 lines), CHANGELOG with full release notes. Dedicated site deferred
- **BMAD comparison**: BMAD has `docs.bmad-method.org` with Diataxis framework. Table stakes. Deferred to v2.1

### Criteria 10: Functional Phase State Machine (Architecture)
- **Gate**: `phase.json` must be read and written by every command and hook. `/status` must produce accurate real-time state
- **Test**: Run `/audit`, check `phase.json` shows Phase 0 in-progress. Run `/status`, get accurate finding counts. Complete audit, `phase.json` shows Phase 0 complete
- **Deliverable**: Update every command and hook to read/write `phase.json`. Add state transition validation
- **v1.0 score**: 1/10 (template exists, nothing reads/writes it)
- **v2.0 score**: 8/10. phase.json read/written by all 8 commands and relevant hooks. /status reads and displays it. Needs live validation
- **BMAD comparison**: BMAD tracks in `sprint-status.yaml` and frontmatter. Our phase.json is now comparable

---

## Part 4: "Surpasses BMAD" Criteria --- Where We Must Be Definitively Better

To surpass BMAD, we don't need to beat them on every dimension. We need to **dominate** in our domain (quality enforcement) and be **at parity** on ecosystem infrastructure. Here are the 5 specific areas where rescue must be demonstrably superior:

### 1. Tool-First Audit Rigor (BMAD score: 0/10, Our target: 9/10)
BMAD agents produce prose. Our agents run `tsc`, `eslint`, `semgrep`, `lighthouse`, `axe-core`, `knip`, `depcruise`, and parse structured JSON output. Every finding is traceable to a tool's output, not an LLM's opinion. **This is already our moat. We need to extend it to multiple stacks.**

### 2. Deterministic-Before-LLM Fix Ordering (BMAD score: 0/10, Our target: 9/10)
`prettier --fix` -> `eslint --fix` -> `knip --fix` -> `npm audit fix` -> then LLM. BMAD has no concept of this. **This is already implemented. We need to document and demonstrate it.**

### 3. Measurable Health Scoring (BMAD score: 1/10, Our target: 9/10)
A single number (0-100) that captures codebase health. Before/after delta tells the rescue story. BMAD has no equivalent. **We have the Devil's Advocate rubric. We need to formalize it into a reproducible scoring algorithm.**

### 4. Regression Prevention (BMAD score: 0/10, Our target: 8/10)
Post-rescue, generate a CI config that runs the same tools continuously. BMAD doesn't address post-ship quality maintenance. **This is unbuilt but unique and valuable.**

### 5. Eval Pipeline (BMAD score: 2/10, Our target: 8/10)
A test suite that verifies the rescue workflow itself produces correct output. BMAD has basic lint scripts. **A full eval pipeline with fixture codebases would set an industry standard.**

### Parity Requirements (must match BMAD, don't need to beat)
- npm distribution (BMAD: 9/10, Our target: 8/10)
- Cross-IDE support (BMAD: 8/10, Our target: 7/10)
- Documentation site (BMAD: 9/10, Our target: 7/10)
- Memory system (BMAD: 7/10, Our target: 6/10)
- Scale adaptation (BMAD: 7/10, Our target: 6/10)

---

## Part 5: Dependency-Ordered Build Sequence for Rescue v2.0

Each item is sequenced by dependency. You cannot build later items without earlier ones.

### Layer 0: Foundation (must exist before anything else)

**0a. Formalize health score algorithm**
- The Devil's Advocate rubric is currently prose. Convert to a deterministic formula: `score = 100 - (critical * 15) - (high * 8) - (medium * 3) - (low * 1) - penalties`
- This is the "before" number in every rescue story
- File: update `devils-advocate.md` with the formula, add a `health-score.sh` script

**0b. Make phase.json functional**
- Every command writes phase start/complete timestamps
- Every hook reads current phase to decide behavior
- `/status` command reads and displays it
- Files: update all 6 command `.md` files, all 7 hook `.sh` files, `status.md`

**0c. Fix hook bugs**
- `session-start.sh`: remove unused `MD5CMD` variable
- `phase-gate.sh`: align with CLAUDE.md gates (fix plan must have "at least one work package", ship gate must check "zero critical items")
- `artifact-validate.sh`: tighten regex for rescue decision (require "Decision: RESCUE" not just substring "RESCUE")
- `security-scanner.sh`: test that `$*` actually receives content in Claude Code hook API
- Semgrep config drift: align Phase 0 and Phase 3 rulesets

### Layer 1: System Understanding (before any new agents)

**1a. System Cartographer Agent**
- New agent: `.claude/agents/phase-0/system-cartographer.md`
- Runs before all other Phase 0 agents
- Produces `docs/audit/00-system-map.md`: tech stack, dependencies (from package.json/requirements.txt/etc), feature inventory, integration list, API surface, data model summary, mermaid diagram
- Update `audit.md` command to run this first (7 agents, not 6)

**1b. Stack Detection (within System Cartographer)**
- The System Cartographer detects the stack as part of its mandate
- Produces a `docs/audit/00-stack-profile.json` with: `{language, framework, packageManager, testRunner, buildCommand, lintCommand, deployTarget}`
- All subsequent agents read this file to adapt their commands
- Requires: parameterized agent mandates (e.g., "run `{{buildCommand}}` instead of `npm run build`")

### Layer 2: Agent Quality (before distribution)

**2a. Artifact schemas**
- Define JSON Schema for each artifact type (audit reports, triage findings, fix reports, validation reports)
- Upgrade `artifact-validate.sh` to validate against schemas (use `npx ajv` or similar)
- Three-tier validation: BLOCK (schema invalid), WARN (schema valid but quality flags), PASS (all clear)

**2b. Context injection between phases**
- When `/triage` starts, automatically load summaries of Phase 0 artifacts into agent context
- When `/fix` starts, load Phase 1 classified findings
- Implementation: each command `.md` file gets an "Auto-load context" section

**2c. Rescue summary synthesis**
- New agent or step at end of Phase 4: `rescue-summary-synthesizer`
- Reads all artifacts, produces `docs/rescue-summary.md` (non-technical) and `docs/rescue-technical-summary.md`
- This is the "handoff document" the evaluation report identified as missing

### Layer 3: Distribution (before community)

**3a. npm package structure**
- Create `@claude-workflows/rescue` package
- `@claude-workflows/cli` for installer
- Installation protocol from SDLC plan (detect existing `.claude/`, archive, install, merge settings)

**3b. Cross-IDE support**
- Cursor: generate `.cursor/rules/rescue.mdc` from agent files
- Codex: generate `.agents/skills/` equivalents
- Start with Claude Code + Cursor (two largest user bases)

**3c. Modular installation**
- `npx claude-workflows install rescue --phase audit` (Phase 0 only)
- `npx claude-workflows install rescue --phase validate` (Phase 3 only)
- `npx claude-workflows install rescue` (full pipeline)

### Layer 4: Quality Assurance (before external release)

**4a. Eval pipeline**
- Create 3 fixture codebases in `tests/fixtures/`:
  - `broken-types/` --- TypeScript errors, missing imports
  - `security-holes/` --- exposed secrets, missing auth, IDOR
  - `stale-deps/` --- outdated packages, unused exports, CVEs
- Expected outputs for each fixture
- Test runner that executes rescue Phase 0 and compares output

**4b. CI for rescue itself**
- GitHub Actions workflow that runs the eval pipeline on every PR
- Validates all agent files parse correctly
- Validates all hook scripts are executable and pass shellcheck

**4c. CI generation for rescued codebases**
- New agent or step in Phase 4: `ci-generator`
- Produces `.github/workflows/quality-gate.yml` that runs `tsc`, `eslint`, `npm audit`, and `playwright test`
- Tailored to the stack detected in Phase 0

### Layer 5: Memory and Scale (before v3.0)

**5a. Project memory**
- At rescue completion, synthesize `docs/memory/rescue-learnings.md`
- Contains: patterns found, fixes applied, stack-specific notes, recommendations for future rescues
- On next rescue of same project, auto-loaded as context

**5b. Agent memory (cross-project)**
- `.claude/memory/rescue/MEMORY.md` (under 200 lines)
- Updated after every rescue with distilled learnings
- Session logs in `.claude/memory/rescue/sessions/`
- Curation: keep only patterns that recur across 2+ rescues

**5c. Scale adaptation**
- Add `/assess` command per SDLC plan
- Trivial: skip entirely. Small: Phase 2+3 only. Medium: Phase 0+2+3. Large: all 5 phases
- Based on: LOC count, file count, dependency count, error count from quick `tsc`/`eslint` probe

### Layer 6: Ecosystem (ongoing)

**6a. Documentation site**
**6b. Community infrastructure** (Discord, CONTRIBUTING.md, issue templates)
**6c. Content pipeline** (before/after rescue stories, LinkedIn posts, YouTube walkthrough)
**6d. Party mode / Rescue Retro** (multi-agent discussion of findings)

---

## Part 6: Composite Scoring --- Actual vs Targets

### Rescue v2.0 Results (Layers 0-6, completed 2026-04-10)

| Dimension | v1.0 Actual | v2.0 Target | v2.0 Actual | Delta | Notes |
|---|---|---|---|---|---|
| Architecture | 5 | 7 | **7** | +2 | Phase state machine, artifact schemas, System Cartographer, three-tier gates |
| AI Pipeline | 2 | 5 | **5** | +3 | Structured output validation, context injection, memory system, eval pipeline |
| Testing | 0 | 4 | **4** | +4 | Eval pipeline with 3 fixtures, shellcheck, CI for repo |
| Security | 4 | 5 | **5** | +1 | Tightened hook regexes, three-tier validation |
| Deployment | 1 | 3 | **3** | +2 | GitHub Actions CI, CI generator agent |
| Claude Code Setup | 7 | 8 | **8** | +1 | phase.json functional, memory system, Cursor rules |
| Documentation | 2 | 5 | **4** | +2 | README rewritten, CONTRIBUTING.md, BUILD_GUIDE.md. Docs site deferred |
| Distribution | 1 | 7 | **5** | +4 | Bash installer with backup/merge/uninstall + Cursor rules. npm/npx deferred to v3.0 |
| Community | 0 | 2 | **2** | +2 | CONTRIBUTING.md, issue templates |
| Business | 0 | 1 | **0** | 0 | No deployed product yet. ProposalPilot rescue is the immediate next step |
| **Composite** | **2.2** | **4.7** | **4.3** | **+2.1** | Missed target on Documentation (-1) and Distribution (-2). Installer closes most of the distribution gap |

**Key insight:** The v2.0 composite (4.1) is below the 4.7 target because npm distribution and docs site were intentionally deferred. The quality-focused layers (Architecture, AI Pipeline, Testing, Claude Code Setup) all hit their targets. This was the right trade-off --- quality before distribution.

### Rescue v2.1 Target (Post-ProposalPilot, Weeks 1-2)

| Dimension | v2.0 Actual | v2.1 Target | How |
|---|---|---|---|
| Architecture | 7 | 7 | Maintained (fix any bugs found during ProposalPilot) |
| AI Pipeline | 5 | 6 | Memory populated with real data, agent output validated, Strategic Roadmap output (AI/MCP recommendations) |
| Testing | 4 | 5 | Real rescue execution test results documented |
| Security | 5 | 5 | Maintained |
| Deployment | 3 | 3 | Maintained |
| Claude Code Setup | 8 | 8 | Maintained |
| Documentation | 4 | 6 | README with before/after health score, real screenshots |
| Distribution | 3 | 3 | Maintained |
| Community | 2 | 3 | 5+ LinkedIn posts with ProposalPilot rescue content |
| Business | 0 | 2 | ProposalPilot rescued + health score delta documented |
| **Composite** | **4.1** | **4.8** | |

### Rescue v3.0 Target (Distribution + multi-stack, Weeks 3-8)

| Dimension | v2.1 | v3.0 Target | How |
|---|---|---|---|
| Architecture | 7 | 8 | Python stack profile proves multi-stack architecture |
| AI Pipeline | 6 | 7 | Token budget tracking (if API available), memory curated from 2+ rescues |
| Testing | 5 | 7 | Eval pipeline expanded to 5+ fixtures, regression detection |
| Security | 5 | 6 | Input validation on hooks, expanded secret patterns |
| Deployment | 3 | 5 | CI/CD improvements, preview deployments |
| Claude Code Setup | 8 | 9 | MCP servers, settings.local.json |
| Documentation | 6 | 7 | Dedicated docs site with Diataxis structure |
| Distribution | 3 | 8 | npx installer, 3+ IDE support, modular install |
| Community | 3 | 5 | Discord, 3+ external rescues validated |
| Business | 2 | 3 | ProposalPilot live + rescue case study published |
| **Composite** | **4.8** | **6.5** | **(approaches BMAD's 6.6)** |

### Rescue v4.0 Target (Ecosystem maturity, Weeks 9-16)

| Dimension | v3.0 | v4.0 Target | How |
|---|---|---|---|
| Architecture | 8 | 9 | 3+ stack profiles, clean module boundaries, typed schemas |
| AI Pipeline | 7 | 8 | Full memory system with cross-project validation, cost tracking |
| Testing | 7 | 8 | Community-contributed fixtures, integration tests |
| Security | 6 | 7 | Expanded SAST profiles, multi-language secret scanning |
| Deployment | 5 | 7 | Monitoring, health endpoint for rescue service |
| Claude Code Setup | 9 | 9 | Maintained |
| Documentation | 7 | 8 | Tutorials, videos, API reference |
| Distribution | 8 | 9 | All major IDEs, expansion packs, awesome-* listed |
| Community | 5 | 7 | Active Discord, regular content, external contributors |
| Business | 3 | 5 | Consulting inquiries, conference talk, products using rescue |
| **Composite** | **6.5** | **7.7** | **(surpasses BMAD)** |

---

## Part 7: Where the SDLC Plan Needs Updates

Based on this cross-referencing, the SDLC master plan should be updated in these areas:

1. **Rescue Phase 0 agent roster**: Add System Cartographer (7 agents, not 6). The SDLC plan's Domain Adaptation table should reflect this.

2. **Rescue-specific `project-context.md`**: The SDLC plan's Context Engineering section should specify that rescue auto-generates this (via System Cartographer), unlike ai-saas where it's manually created.

3. **Memory system**: The SDLC plan's "Not In Scope" designation for persistent memory conflicts with the evaluation's finding that this is a severe gap. Recommendation: move from "not in scope" to "Layer 5, v3.0" --- deferred but planned, not rejected.

4. **Eval pipeline**: Add to Platform Infrastructure table. This is critical infrastructure that the SDLC plan doesn't mention.

5. **CI generation**: Add a "Regression Prevention Engineer" or expand the DevOps Engineer's mandate to include post-rescue CI config generation for rescue-domain workflows.

6. **Multi-stack profiles**: The Domain Adaptation table should explicitly state which stacks each workflow supports, and rescue should have a roadmap from "Node-only" to "Node + Python + Go."

7. **Community infrastructure**: Add to Platform Infrastructure table alongside Documentation site.

8. **Cost tracking**: Add per-rescue cost reporting as a standard Phase 4 artifact across all workflow variants.

---

## Part 8: Version Roadmap (v2.0 through v4.0)

```
v2.0.0 (COMPLETE, 2026-04-10) ---- Workflow architecture built, verified, committed
  |  24 agents, 8 commands, 7 hooks, 7 schemas, memory system, eval pipeline, CI
  |  Composite: 4.1/10
  |
  v-- ProposalPilot Live Test (IMMEDIATE NEXT STEP)
  |     Run full 5-phase rescue on real codebase
  |     Validate all agents produce correct artifacts
  |     Generate first real health score delta
  |     Populate memory system with real data
  |     Exit: 7 audit reports + rescue decision + health score improvement
  |
v2.1.0 -- Post-test hardening + strategic recommendations
  |     Fix all bugs found during ProposalPilot rescue
  |     Add Strategic Roadmap output to Rescue Synthesizer (AI/MCP opportunities,
  |       ecosystem workflow recommendations, improvement roadmap)
  |     Update README with real before/after health score + screenshots
  |     Publish 5+ LinkedIn posts with ProposalPilot rescue content
  |     Composite target: 4.8/10
  |     Exit: README with real health score, first content published, 50+ stars
  |
v3.0.0 -- Distribution + multi-stack
  |     Build npx claude-workflows install rescue
  |     Add Python/Django stack profile (proves multi-stack architecture)
  |     Run 3+ external rescues for validation
  |     Build docs site with getting-started tutorial
  |     Composite target: 6.5/10 (approaches BMAD's 6.6)
  |     Exit: npx works, 3+ external rescues, Python profile, 500+ stars
  |
v4.0.0 -- Ecosystem maturity
        3+ stack profiles, community contributions, consulting pipeline
        Active Discord, YouTube tutorials, conference talk
        Composite target: 7.7/10 (surpasses BMAD)
        Exit: Surpasses BMAD composite, first consulting engagement
```

### Strategic Principles (unchanged from original strategy)

1. **Ship outward, not inward** --- if the work isn't visible outside your terminal, it doesn't count
2. **One excellent thing before two good things** --- rescue to 1000 stars before touching migration workflow
3. **External validation before internal optimization** --- get someone else to use it, then refine
4. **Revenue is the ultimate validator** --- stars validate interest, revenue validates value
5. **The system serves the product, not the other way around** --- products are the output, workflows are the tool
6. **Distribution is the product** --- npm package > GitHub repo > tar.gz > "clone and copy"
7. **Content is compounding** --- every rescue is a blog post, every product is a case study
