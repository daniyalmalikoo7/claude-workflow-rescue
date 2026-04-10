---
name: Update Plans to Current State
overview: Update both plan files to reflect v2.0.0 completion (todo statuses, scoring tables, next milestones) and add the forward-looking strategic roadmap through v4.0 with ProposalPilot as the immediate next step.
todos:
  - id: update-eval-report
    content: "Update rescue_workflow_evaluation_report plan: mark 8 todos completed, 4 pending, update scoring table from 2.2 to 4.1, add v2.0 status section"
    status: completed
  - id: update-strategic-plan
    content: "Update strategic_validation_and_criteria plan: mark 14 todos completed, 3 pending, split L6 into done/deferred, update Part 1 alignment matrix, update Part 6 scoring tables"
    status: completed
  - id: add-roadmap-todos
    content: "Add 9 new forward-looking todos to strategic plan: ProposalPilot test, bug fixes, memory population, README update, Python profile, npm, docs, external validation, content"
    status: completed
  - id: add-roadmap-section
    content: Add v2.1-v4.0 roadmap section to strategic plan with version milestones, goals, and exit criteria
    status: completed
isProject: false
---

# Update Plan Files and Todos to Current State

Both plan files are frozen at v1.0.0 state --- all todos show `pending`, all scoring tables show pre-build numbers. The v2.0.0 build completed and was verified (84 files, 0 failures, committed as `7e3af2d`). These files need to reflect reality.

---

## File 1: Evaluation Report

[`.cursor/plans/rescue_workflow_evaluation_report_3210fd60.plan.md`](.cursor/plans/rescue_workflow_evaluation_report_3210fd60.plan.md)

### Todo status updates (12 items)

- `stack-detection` -> **completed** (System Cartographer + `node-typescript.json` profile built)
- `system-cartographer` -> **completed** (150-line agent at `.claude/agents/phase-0/system-cartographer.md`)
- `npm-distribution` -> **pending** (deferred to v3.0, focus on quality first)
- `cross-ide` -> **completed** (`.cursor/rules/rescue.mdc` created, Claude Code primary)
- `phase-state` -> **completed** (`phase.json` read/written by all 8 commands + hooks)
- `scale-adaptation` -> **completed** (`/assess` command with Trivial/Small/Medium/Large routing)
- `memory-system` -> **completed** (two-tier: `.claude/memory/rescue/` cross-project + `docs/memory/` project-specific)
- `eval-pipeline` -> **completed** (`tests/eval-runner.sh` + 3 fixture codebases)
- `docs-site` -> **pending** (deferred, README serves as primary docs for v2.0)
- `multi-stack` -> **pending** (architecture built, only Node/TS profile implemented)
- `ci-generation` -> **completed** (`ci-generator.md` agent in Phase 4)
- `modular-install` -> **pending** (deferred with npm distribution to v3.0)

### Scoring table updates (line ~265)

Update the dimension scoring to reflect v2.0 state:

| Dimension | v1.0 | v2.0 (current) | Change |
|-----------|------|-----------------|--------|
| Architecture | 5/10 | 7/10 | phase.json functional, artifact schemas, System Cartographer, three-tier gates |
| AI Pipeline | 2/10 | 5/10 | structured output validation, context injection, memory system, eval pipeline |
| Testing | 0/10 | 4/10 | eval pipeline with 3 fixtures, shellcheck on hooks, CI for repo |
| Security | 4/10 | 5/10 | tightened hook regexes, three-tier validation |
| Deployment | 1/10 | 3/10 | GitHub Actions CI, CI generator agent for rescued codebases |
| Claude Code Setup | 7/10 | 8/10 | phase.json functional, memory system, Cursor rules |
| Documentation | 2/10 | 4/10 | README rewritten, CONTRIBUTING.md, BUILD_GUIDE.md, CHANGELOG updated |
| Distribution | 1/10 | 3/10 | Cursor support, version-tagged commits, but no npm yet |
| Community | 0/10 | 2/10 | CONTRIBUTING.md, issue templates, but no external presence yet |
| Business | 0/10 | 0/10 | no deployed product yet (ProposalPilot rescue is the next step) |
| **Composite** | **2.2** | **4.1** | |

### Add "v2.0 Status" section after "Final Verdict"

A brief section noting v2.0 is built, committed, verified, and that ProposalPilot testing is the next milestone. Update the final verdict to acknowledge progress while noting remaining gaps.

---

## File 2: Strategic Validation Plan

[`.cursor/plans/strategic_validation_and_criteria_38683085.plan.md`](.cursor/plans/strategic_validation_and_criteria_38683085.plan.md)

### Todo status updates (17 items)

- `L0a-health-score` -> **completed**
- `L0b-phase-json` -> **completed**
- `L0c-fix-hooks` -> **completed**
- `L1a-system-cartographer` -> **completed**
- `L1b-stack-profiles` -> **completed**
- `L2a-artifact-schemas` -> **completed**
- `L2b-context-injection` -> **completed**
- `L2c-rescue-summary` -> **completed**
- `L3a-npm-package` -> **pending** (deferred to v3.0)
- `L3b-cursor-support` -> **completed**
- `L3c-modular-install` -> **pending** (deferred to v3.0)
- `L4a-eval-pipeline` -> **completed**
- `L4b-ci-self` -> **completed**
- `L4c-ci-generation` -> **completed**
- `L5a-project-memory` -> **completed**
- `L5b-agent-memory` -> **completed**
- `L5c-scale-adapt` -> **completed**
- `L6-docs-community` -> update content to note CONTRIBUTING.md + issue templates done, docs site + Discord deferred

### Add new forward-looking todos for v2.1-v4.0

New todos to add:

- `live-test-proposalpilot` -- Run full 5-phase rescue on ProposalPilot, document findings, measure health score delta
- `fix-workflow-bugs` -- Fix any bugs discovered during ProposalPilot rescue (agent output issues, hook failures, schema mismatches)
- `populate-memory` -- First real data in memory system from ProposalPilot rescue
- `before-after-readme` -- Update README with real before/after health score and screenshots from ProposalPilot
- `python-stack-profile` -- Add Python/Django stack profile to prove multi-stack architecture
- `npm-distribution` -- Build `npx claude-workflows install rescue` installer
- `docs-site` -- Documentation site with getting-started tutorial and rescue walkthrough
- `external-validation` -- 5+ external developers use rescue on their codebases, collect feedback
- `content-pipeline` -- 5+ LinkedIn posts with real screenshots from ProposalPilot rescue

### Update scoring tables in Part 6

The v2.0 target column should become "v2.0 Actual" with real scores. Shift v2.0 targets that weren't met into v2.1. Update v3.0 and v4.0 targets accordingly.

### Update Part 1 alignment matrix

Several gaps identified in Part 1 were addressed in v2.0. Mark them with current status:
- "No stack detection" -> Addressed (System Cartographer + stack profiles)
- "No system understanding before audit" -> Addressed (System Cartographer)
- "Dead phase.json" -> Addressed (functional state machine)
- "No agent memory" -> Addressed (two-tier memory system)
- "No party mode" -> Addressed (`/retro` command)
- "No eval pipeline" -> Addressed (`tests/eval-runner.sh`)
- "No CI generation post-rescue" -> Addressed (CI Generator agent)
- "No community" -> Partially addressed (CONTRIBUTING.md, issue templates)

Still pending: npm distribution, cross-IDE beyond Cursor, multi-stack profiles, docs site, Discord

---

## Long-Term Strategic Roadmap (to be added to strategic plan)

```
v2.0.0 (CURRENT) -- Workflow architecture complete, verified, committed
  |
  v-- ProposalPilot Live Test (immediate next step)
  |     Goal: First real rescue, health score delta, populate memory
  |     Exit: 7 audit reports + rescue decision + health score improvement
  |
v2.1.0 -- Post-test hardening
  |     Goal: Fix all bugs found during ProposalPilot, before/after in README
  |     Exit: README with real health score, 5+ LinkedIn posts, 50+ stars
  |
v3.0.0 -- Distribution + multi-stack
  |     Goal: npm installer, Python profile, external validation
  |     Exit: npx works, 3+ external rescues, 500+ stars
  |
v4.0.0 -- Ecosystem maturity
        Goal: Docs site, community, consulting pipeline
        Exit: Surpasses BMAD composite score (6.6+), conference talk
```
