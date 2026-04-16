# CLAUDE.md Writing Guide

## Core Principle

CLAUDE.md is loaded into every session. Each line costs tokens and competes for attention.
Ask: "Would removing this cause Claude to make mistakes?" If not, cut it.

## Size Budget

- **Target: 35-80行**（Anthropic内部チームは60-80行で運用）
- Instruction budget: ~150-200 before compliance drops。System promptが~50消費 → **残り100-150**
- 300行は多すぎる。100行でも手戻り発生の報告あり
- 35行+rules分離で手戻りゼロ vs 100行で3回手戻りという実測データあり
- Instruction overload causes **uniform** degradation across ALL instructions
- CLAUDE.mdはSystem Promptではなく**User Messageとして後付け**される仕様 → 会話が進むほど効果減衰

### Proven Split: 35-Line CLAUDE.md + .claude/rules/

| CLAUDE.md (35行) | .claude/rules/ (条件付き読込) |
|-------------------|-------------------------------|
| Project overview (1-2行) | Code style details |
| Tech stack with versions (4-5行) | Test conventions |
| Commands table (5-6行) | Security rules |
| Directory structure (5-6行) | File-type-specific rules |
| Behavioral principles (5行) | Domain-specific knowledge |

`.claude/rules/` は `paths` で適用対象ファイルを指定でき、必要なときだけ読み込まれる。

## What to Include

### Must-Have (3 Essential Elements)

1. **Project one-liner** — what this project does, for whom
2. **Frequently used commands** — build, test, lint, deploy
3. **Project-specific traps** — in "trigger → action" format

### Good to Include

- Bash commands Claude can't guess
- Code style rules that differ from defaults
- Testing instructions and preferred runners
- Repo etiquette (branch naming, PR conventions)
- Architectural decisions specific to the project
- Dev environment quirks (env vars, runtime)
- Non-obvious gotchas

### Do NOT Include

- Anything Claude can figure out by reading code
- Standard language conventions Claude already knows
- Detailed API docs (link instead)
- Info that changes frequently
- File-by-file codebase descriptions
- Self-evident practices ("write clean code")
- Code style that linters/formatters handle

## Structure Pattern

```markdown
# Project Name
One-line description of what this project does.

## Commands
- `npm run dev` — start dev server
- `npm test` — run tests (prefer single file: `npm test -- path/to/test`)
- `npm run lint` — lint check

## Architecture
Brief description of key directories and their roles.

## Rules
- IMPORTANT: Always run tests before committing
- Use kebab-case for file names
- When touching API routes, update OpenAPI spec in docs/api.yaml
```

## Placement Strategy

| Location | Scope | Use Case |
|----------|-------|----------|
| `~/.claude/CLAUDE.md` | All sessions | Personal global preferences |
| `./CLAUDE.md` | Project (git shared) | Team-wide rules |
| `./CLAUDE.local.md` | Project (gitignored) | Personal project notes |
| `./sub-dir/CLAUDE.md` | Subdirectory | Monorepo package rules |

## Emphasis Techniques

- Use `IMPORTANT:` or `YOU MUST` for critical rules
- Place most important rules at the top (primacy effect)
- Use `@path/to/file` imports for external references:
  ```markdown
  See @README.md for project overview.
  Git workflow: @docs/git-instructions.md
  ```

## Maintenance

- Treat as a **living document** — update when Claude makes wrong choices
- Review when things go wrong, prune regularly
- Check into git so the team can contribute
- If Claude ignores a rule, the file is probably too long

## Anti-Pattern: Auto-Generation

`/init` produces a starting point but tends to be verbose. Always manually refine.
Each line carries outsized impact — auto-generated boilerplate wastes that leverage.
