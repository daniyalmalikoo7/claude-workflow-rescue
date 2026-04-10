# Changelog

## [2.0.1] — 2026-04-10

### Added — Installer
- **install.sh**: One-command installer that backs up existing `.claude/`, `CLAUDE.md`, `settings.json`, merges permissions, creates runtime directories, and generates an uninstaller. Supports `--dry-run` for preview. Replaces manual `cp -r` installation.

## [2.0.0] — 2026-04-10

### Added — New agents
- **System Cartographer** (Phase 0, Step 0): Maps the codebase before any audit tool runs — stack detection, feature inventory, integration map, data model, mermaid system diagram. Produces `docs/audit/00-system-map.md` and `docs/audit/00-stack-profile.json`.
- **CI Generator** (Phase 4): Produces `.github/workflows/quality-gate.yml` for the rescued codebase, matching the exact tools used during rescue. Regression prevention.
- **Rescue Synthesizer** (Phase 4): Produces final rescue summary (health score delta, findings resolution, deferred items) and distills learnings into memory system.

### Added — New commands
- `/assess`: Quick complexity assessment — recommends LIGHT / STANDARD / FULL ceremony level based on file count, dependency count, and error count.
- `/retro`: Multi-agent retrospective — Devil's Advocate, Security Engineer, and QA Lead debate ship-readiness in one conversation.

### Added — Infrastructure
- **Artifact schemas** (`.claude/schemas/`): 7 JSON schemas defining required structure for each artifact type. Three-tier validation: BLOCK/WARN/PASS.
- **Stack profiles** (`.claude/state/stack-profiles/`): Node/TypeScript profile with tool commands, auto-fix order, thresholds. Architecture supports future Python/Go/Rust profiles.
- **Memory system** (`.claude/memory/rescue/`): Cross-project learning with INDEX.md, MEMORY.md (<200 lines curated), and session logs. Project-specific learnings in `docs/memory/rescue-learnings.md`.
- **Cursor IDE support** (`.cursor/rules/rescue.mdc`): Full agent orchestration rules for Cursor IDE.
- **GitHub Actions CI** (`.github/workflows/rescue-ci.yml`): CI for the rescue workflow repository itself — validates structure, runs shellcheck on hooks, validates JSON schemas, checks agent file quality.
- **Eval pipeline** (`tests/`): 3 fixture codebases (broken-types, security-holes, stale-deps) with expected outputs and test runner.
- **Community infrastructure**: CONTRIBUTING.md, issue templates (bug report, feature request).

### Changed — Existing agents
- **Devil's Advocate**: Health score formula is now deterministic and auditable. Explicit formulas for each category (Build, Security, Runtime, Dependencies, Architecture) with intermediate calculations shown. Fixed "METIUMs" typo.

### Changed — Commands
- All 6 existing commands now write to `.claude/state/phase.json` on phase transitions.
- All commands now inject context from previous phases (summaries of prior artifacts).
- `/audit` runs 7 agents (was 6), starting with System Cartographer.
- `/ship` runs 6 agents (was 4), adding CI Generator and Rescue Synthesizer.
- `/status` reads phase.json for accurate state, stack profile for tool commands, memory for learnings.

### Changed — Hooks
- **phase-gate.sh**: Aligned with CLAUDE.md gates. Triage gate requires "Decision: RESCUE" (not just substring). Fix gate checks work packages exist. Ship gate warns on CRITICAL references. Stack-profile-aware build commands.
- **artifact-validate.sh**: Three-tier BLOCK/WARN/PASS validation. Checks artifact length, required sections, severity categories. Validates rescue decision format strictly.
- **session-start.sh**: Removed dead MD5CMD code. Reads phase.json for phase/health/decision display. Updated counts for 7 audit reports.
- **session-end.sh**: Writes session logs to `docs/memory/sessions/` for memory system.
- **auto-commit.sh**: Phase-aware commit messages. Detects memory and workflow file changes.
- **quality-gate.sh**: Reads stack profile for build/type commands. Checks `lib/` and `packages/` directories.

### Changed — Root files
- **CLAUDE.md**: Updated for 24 agents, 7 principles (added "understand before auditing"), state tracking section, memory system section.
- **plugin.json**: v2.0.0, added assess and retro commands, added cursor tag.
- **README.md**: Complete rewrite — documents all new features, scale adaptation, memory system, Cursor support, contributing link.

## [1.0.0] — 2026-04-08

### Added
- Initial release: 21-agent rescue pipeline across 5 phases
- 6 audit agents, 2 triage agents, 4 fix agents, 5 validation agents, 4 ship agents
- 6 slash commands: /audit, /triage, /fix, /validate, /ship, /status
- 7 shell hooks: phase-gate, artifact-validate, session-start, session-end, auto-commit, quality-gate, security-scanner
- 5 skill files: engineering-standard, uiux-standard, security-patterns, audit-tools, assembly-stack
- Phase state template, plugin manifest, settings.json, .claudeignore
- Note: macOS may need `md5 -q` fallback instead of `md5sum` in hooks
