---
name: Strategic Validation and Criteria
overview: Cross-references the evaluation report against the SDLC master plan to validate alignment, identify gaps the plan doesn't address, define the exact "surpasses BMAD / Anthropic-shippable" criteria per dimension, and produce a dependency-ordered todo sequence for rescue v2.0.
todos:
  - id: L0a-health-score
    content: Formalize health score as deterministic algorithm in devils-advocate.md + health-score.sh
    status: pending
  - id: L0b-phase-json
    content: "Make phase.json functional: all commands write state, all hooks read state, /status displays it"
    status: pending
  - id: L0c-fix-hooks
    content: "Fix hook bugs: session-start MD5CMD dead code, phase-gate alignment with CLAUDE.md, artifact-validate regex, Semgrep config drift"
    status: pending
  - id: L1a-system-cartographer
    content: Build System Cartographer Agent (Phase 0, Step 0) with stack detection, feature inventory, integration list, mermaid diagram
    status: pending
  - id: L1b-stack-profiles
    content: Create parameterized stack profiles so agents read buildCommand/lintCommand from 00-stack-profile.json instead of hardcoded npm
    status: pending
  - id: L2a-artifact-schemas
    content: Define JSON Schema per artifact type, upgrade artifact-validate.sh to three-tier BLOCK/WARN/PASS validation
    status: pending
  - id: L2b-context-injection
    content: Add auto-load context sections to each command .md so phases inject previous phase summaries
    status: pending
  - id: L2c-rescue-summary
    content: Add rescue summary synthesis step at end of Phase 4 producing technical + non-technical handoff docs
    status: pending
  - id: L3a-npm-package
    content: Create @claude-workflows/cli and @claude-workflows/rescue npm packages with installer
    status: pending
  - id: L3b-cursor-support
    content: Generate .cursor/rules/ files from agent sources for Cursor IDE support
    status: pending
  - id: L3c-modular-install
    content: Support --phase flag for installing audit-only, validate-only, or full pipeline
    status: pending
  - id: L4a-eval-pipeline
    content: Create 3 fixture codebases (broken-types, security-holes, stale-deps) with expected outputs and test runner
    status: pending
  - id: L4b-ci-self
    content: "GitHub Actions workflow for rescue repo: eval pipeline + shellcheck on hooks + agent file validation"
    status: pending
  - id: L4c-ci-generation
    content: Add CI generator agent in Phase 4 that produces .github/workflows/quality-gate.yml for rescued codebases
    status: pending
  - id: L5a-project-memory
    content: Post-rescue synthesis of docs/memory/rescue-learnings.md, auto-loaded on next rescue of same project
    status: pending
  - id: L5b-agent-memory
    content: Cross-project .claude/memory/rescue/MEMORY.md under 200 lines with session logs and curation
    status: pending
  - id: L5c-scale-adapt
    content: "Add /assess command: Trivial/Small/Medium/Large complexity routing that skips unnecessary phases"
    status: pending
  - id: L6-docs-community
    content: Documentation site + Discord + CONTRIBUTING.md + content pipeline (before/after rescue stories)
    status: pending
isProject: false
---

# Strategic Validation: Evaluation Report vs. SDLC Plan vs. Anthropic-Ship Criteria

---

## Part 1: Alignment Matrix --- What the SDLC Plan Already Solves

The SDLC plan is comprehensive. Most evaluation report findings map to a section the plan already addresses. The question is: **does the plan's solution actually close the gap for rescue specifically, or is it a future-state aspiration that doesn't help rescue v2.0?**

### Gaps the SDLC Plan Addresses (with varying maturity)

| Evaluation Finding | SDLC Plan Section | Plan Maturity | Rescue-Specific Action Still Needed |
|---|---|---|---|
| No stack detection | Not explicitly addressed (assembly-stack says "inherits project's existing stack" but no detection mechanism) | Gap in plan | Yes --- need a Stack Detection Agent or `project-context.md` equivalent |
| No system understanding before audit | Q4: System Cartographer recommendation | Evaluation-only (not in SDLC plan) | Yes --- the SDLC plan's Phase 0 for rescue has no Domain Researcher/Business Analyst equivalent; rescue jumps straight to tool execution |
| No npm distribution | Distribution & Platform Architecture section | Designed, not built | Yes --- `npx claude-workflows install rescue` is fully specced in the plan |
| No cross-IDE support | Cross-IDE Support table in Distribution section | Designed, not built | Yes --- plan specifies Claude Code, Cursor, Codex, VS Code, Gemini CLI |
| No scale adaptation | Scale Adaptation Architecture section | Designed, not built | Yes --- plan has Trivial/Small/Medium/Large complexity routing |
| Dead phase.json | Context Engineering Architecture section | Partially designed | Yes --- plan acknowledges "phase state machine" but doesn't specify who writes to it |
| No agent memory | Context Engineering Architecture > "Not In Scope" | **Explicitly deferred** | **Conflict** --- the plan says "Persistent memory across sessions: Handled by the docs/memory/ checkpoint system, not by the workflow engine" but no such `docs/memory/` system exists anywhere |
| No party mode | Competitive Positioning > "Story-file context passing first, party mode later" | Acknowledged gap, deferred | Correct prioritization for rescue (linear pipeline) |
| No eval pipeline | Not in SDLC plan | **Gap in plan** | Yes --- neither the plan nor rescue has any self-testing |
| No CI generation post-rescue | Not in SDLC plan | **Gap in plan** | Yes --- no agent produces a GitHub Actions config |
| No multi-stack support | Domain Adaptation table mentions rescue is for "existing codebase repair" but doesn't specify multi-stack | **Gap in plan** | Yes --- the plan assumes rescue = Node/TS but doesn't address Python/Go/Rust rescues |
| No docs site | Platform Infrastructure table lists "Documentation site" as "Not started" | Acknowledged gap | Yes |
| No community | Platform Infrastructure table lists nothing about community | **Gap in plan** | Yes --- no Discord, CONTRIBUTING.md, content strategy in the platform spec |
| No cost tracking per rescue | Not in SDLC plan | **Gap in plan** | Yes --- Anthropic would require this |

### Summary: 5 Gaps the SDLC Plan Does NOT Address

1. **Eval pipeline / self-testing** --- the plan has no mention of testing the workflow system itself
2. **CI generation post-rescue** --- no agent produces regression prevention config
3. **Multi-stack rescue profiles** --- the plan treats rescue as Node-only
4. **Community infrastructure** --- Discord, CONTRIBUTING.md, content strategy absent from platform spec
5. **Memory system for rescue** --- the plan explicitly defers this but the evaluation shows it's critical for the "Anthropic-shippable" bar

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
- **Current score**: 0/10. Hardcoded to Node.js
- **BMAD comparison**: BMAD uses `project-context.md` (manual/auto-generated). Our approach (auto-detection + tool profile loading) would surpass BMAD

### Criteria 2: Structured Output Validation (AI Pipeline)
- **Gate**: Every agent artifact must be validated against a schema before being accepted
- **Test**: An agent that produces a malformed audit report (missing Summary section, wrong severity categories) should be caught and rejected automatically
- **Deliverable**: JSON Schema or Zod schema per artifact type, validation in `artifact-validate.sh` upgraded from regex to schema validation
- **Current score**: 2/10. `artifact-validate.sh` uses `grep` for substring matching
- **BMAD comparison**: BMAD validates workflow steps via frontmatter state tracking. Our approach (schema validation of every artifact) would surpass BMAD

### Criteria 3: Eval Pipeline with Regression Detection (Testing)
- **Gate**: The workflow must have a test suite that runs against known-broken codebases and verifies output quality
- **Test**: A CI pipeline that runs rescue against 3 fixture codebases (one with type errors, one with security holes, one with stale deps) and asserts: correct findings detected, correct severity assigned, correct fix ordering
- **Deliverable**: `tests/eval/` directory with fixture repos, expected outputs, and a test runner
- **Current score**: 0/10
- **BMAD comparison**: BMAD has lint scripts for agent building. Our approach (full eval pipeline) would surpass BMAD significantly

### Criteria 4: npm Distribution with Cross-IDE Support (Distribution)
- **Gate**: `npx claude-workflows install rescue` must work from scratch in under 60 seconds
- **Test**: Fresh directory, run the installer, select Claude Code + Cursor, verify all files are placed correctly
- **Deliverable**: `@claude-workflows/cli` npm package + `@claude-workflows/rescue` module
- **Current score**: 1/10
- **BMAD comparison**: BMAD has this (`npx bmad-method install`). This is table stakes, not differentiation

### Criteria 5: Context Persistence and Memory (AI Pipeline)
- **Gate**: The workflow must persist learnings across rescue sessions and across different projects
- **Test**: Run rescue on Project A. Run rescue on Project B (same stack). Verify that Project B's rescue benefits from patterns learned on Project A
- **Deliverable**: `docs/memory/rescue-learnings.md` (project-specific) + `.claude/memory/rescue-agent/MEMORY.md` (cross-project, under 200 lines)
- **Current score**: 0/10
- **BMAD comparison**: BMAD's sanctum system is mature (6 core files, two-tier memory, PULSE curation). We need at minimum a functional two-tier system

### Criteria 6: Cost Tracking and Token Budget (AI Pipeline)
- **Gate**: Every rescue must report: total tokens consumed, estimated cost, tokens per phase, tokens per agent
- **Test**: After rescue completes, `docs/reports/cost-report.md` exists with per-phase and per-agent token counts
- **Deliverable**: Token counting hook that wraps every agent invocation + cost-report agent in Phase 4
- **Current score**: 0/10
- **BMAD comparison**: BMAD doesn't track this either. This would be a **differentiator**

### Criteria 7: System Understanding Before Audit (Architecture)
- **Gate**: Phase 0 must produce a system map before running any audit tool
- **Test**: Point rescue at an unknown codebase. Verify `docs/audit/00-system-map.md` exists with: tech stack, feature inventory, integration list, data model summary, API surface map
- **Deliverable**: System Cartographer Agent as Phase 0, Step 0
- **Current score**: 0/10
- **BMAD comparison**: BMAD has `generate-project-context` workflow. Our approach (auto-generated system map with mermaid diagrams) would be more visual and comprehensive

### Criteria 8: Three-Tier Artifact Validation (Architecture)
- **Gate**: Every phase gate must use BLOCK/WARN/PASS, not binary pass/fail
- **Test**: A rescue where one audit report has a minor formatting issue should WARN (proceed with acknowledgment), not BLOCK
- **Deliverable**: Upgrade `phase-gate.sh` and `artifact-validate.sh` to three-tier system, surface warnings to user
- **Current score**: 3/10 (current hooks have `exit 2` BLOCK and `echo WARN` but no formal tier system)
- **BMAD comparison**: BMAD doesn't have this. **Differentiator**

### Criteria 9: Documentation Site (Documentation)
- **Gate**: A docs site must exist with: getting-started tutorial, rescue walkthrough (before/after), architecture explanation, agent reference
- **Test**: A developer unfamiliar with the system can complete a rescue by following the docs, without reading agent source files
- **Deliverable**: Static site (Starlight/Astro or similar) deployed at `docs.claude-workflows.dev` or equivalent
- **Current score**: 2/10
- **BMAD comparison**: BMAD has `docs.bmad-method.org` with Diataxis framework. Table stakes

### Criteria 10: Functional Phase State Machine (Architecture)
- **Gate**: `phase.json` must be read and written by every command and hook. `/status` must produce accurate real-time state
- **Test**: Run `/audit`, check `phase.json` shows Phase 0 in-progress. Run `/status`, get accurate finding counts. Complete audit, `phase.json` shows Phase 0 complete
- **Deliverable**: Update every command and hook to read/write `phase.json`. Add state transition validation
- **Current score**: 1/10 (template exists, nothing reads/writes it)
- **BMAD comparison**: BMAD tracks in `sprint-status.yaml` and frontmatter. Comparable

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

## Part 6: Composite Scoring Targets

### Rescue v2.0 Target (Weeks 1-4, Layers 0-3)

| Dimension | Current | v2.0 Target | How |
|---|---|---|---|
| Architecture | 5 | 7 | Phase state machine, artifact schemas, system cartographer |
| AI Pipeline | 2 | 5 | Structured output validation, context injection, cost tracking stub |
| Testing | 0 | 4 | Eval pipeline with 3 fixtures, shellcheck on hooks |
| Security | 4 | 5 | Fix Semgrep config drift, tighten hook regexes |
| Deployment | 1 | 3 | npm package published, GitHub Actions for rescue itself |
| Claude Code Setup | 7 | 8 | hooks.json wiring, phase.json functional |
| Documentation | 2 | 5 | Docs site with getting-started + rescue walkthrough |
| Distribution | 1 | 7 | npx installer, Cursor support, modular install |
| Community | 0 | 2 | README with badges/screenshots, CONTRIBUTING.md |
| Business | 0 | 1 | ProposalPilot as proof-of-rescue case study |
| **Composite** | **2.2** | **4.7** | |

### Rescue v3.0 Target (Weeks 5-8, Layers 4-5)

| Dimension | v2.0 | v3.0 Target | How |
|---|---|---|---|
| Architecture | 7 | 8 | Multi-stack detection, monorepo awareness |
| AI Pipeline | 5 | 7 | Memory system, token budget enforcement, health score algorithm |
| Testing | 4 | 7 | Eval pipeline expanded to 5+ fixtures, regression detection |
| Security | 5 | 6 | Input validation on hooks, expanded secret patterns |
| Deployment | 3 | 5 | CI/CD for rescue repo, preview deployments on PRs |
| Claude Code Setup | 8 | 9 | MCP servers, settings.local.json |
| Documentation | 5 | 7 | Full docs site with Diataxis structure |
| Distribution | 7 | 8 | 3+ IDE support, expansion packs |
| Community | 2 | 5 | Discord, 5+ content pieces published |
| Business | 1 | 3 | ProposalPilot live + rescue case study published |
| **Composite** | **4.7** | **6.5** | **(matches BMAD's current 6.6)** |

### Rescue v4.0 Target (Weeks 9-16, Layer 6 + differentiation)

| Dimension | v3.0 | v4.0 Target | How |
|---|---|---|---|
| Architecture | 8 | 9 | 3+ stack profiles, clean module boundaries, typed schemas |
| AI Pipeline | 7 | 8 | Full memory system, eval pipeline with regression, cost tracking |
| Testing | 7 | 8 | Eval pipeline as standard, community-contributed fixtures |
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
