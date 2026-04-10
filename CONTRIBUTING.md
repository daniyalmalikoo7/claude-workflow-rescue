# Contributing to claude-workflow-rescue

Thank you for your interest in improving the rescue workflow. This document explains how to contribute effectively.

## How the project is structured

```
.claude/
├── agents/       # Agent definitions (markdown) — one file per agent, organized by phase
├── commands/     # Slash commands (markdown) — orchestrate agents within a phase
├── hooks/        # Shell scripts — enforce phase gates and quality checks
├── skills/       # Shared knowledge files (markdown) — referenced by multiple agents
├── schemas/      # JSON schemas — define required structure for each artifact type
├── state/        # Phase tracking template and stack profiles
└── memory/       # Cross-project learnings (curated <200 lines)
```

## Types of contributions

### Bug reports
If an agent produces incorrect output, a hook fails unexpectedly, or a phase gate doesn't enforce correctly — file an issue with:
- Which agent/hook/command failed
- The codebase you were rescuing (tech stack, approximate size)
- Expected behavior vs actual behavior
- The specific artifact content (if applicable)

### Agent improvements
The most impactful contributions improve agent mandates — making them more precise, more stack-aware, or better at handling edge cases. When improving an agent:
- Keep it under 150 lines
- Keep the four standard sections: Inputs, Mandate, Anti-patterns, Output
- Test against a real codebase, not hypothetical scenarios
- Don't add framework-specific logic that doesn't apply broadly

### New stack profiles
The rescue workflow currently supports Node.js/TypeScript projects. Adding a stack profile for Python, Go, Rust, or other languages is high-value. A stack profile maps every tool command to the stack-appropriate equivalent. See `.claude/state/stack-profiles/node-typescript.json` for the format.

### Hook improvements
Shell hooks enforce quality gates. They must be:
- POSIX-compatible (no bashisms unless guarded)
- Cross-platform (macOS + Linux at minimum)
- Fast (hooks run on every tool use — keep them under 1 second)
- Pass shellcheck with zero warnings

## Development workflow

1. Fork the repository
2. Create a branch: `git checkout -b improve/agent-name` or `fix/hook-name`
3. Make your changes
4. Run the eval pipeline: `bash tests/eval-runner.sh`
5. Verify hooks pass shellcheck: `shellcheck .claude/hooks/*.sh`
6. Submit a PR with a clear description of what changed and why

## Code style

- Agent files: markdown with four sections (Inputs, Mandate, Anti-patterns, Output)
- Hook files: bash, POSIX-compatible, shellcheck clean
- Commit messages: conventional commits (`fix(agent): description`, `feat(hook): description`)

## What we don't accept

- Agents that assume a specific codebase structure beyond what the stack profile defines
- Hooks that block without clear explanation (always explain WHY something is blocked)
- Changes that break existing phase gate enforcement
- Additions of new dependencies or tooling requirements without justification
