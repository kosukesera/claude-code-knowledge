# Claude Code Best Practices Summary

Universally applicable knowledge extracted from official docs, community, and real-world usage.

---

## Top 10 High-Impact Practices

### 1. Verification is the highest-leverage investment

Tests, screenshots, expected outputs — anything that lets Claude check its own work.
Without verification, you are the only feedback loop. With it, Claude self-corrects.

### 2. CLAUDE.md = extreme brevity wins

- **35-80行が最適**。100行で手戻り増、300行は大半が無視される
- CLAUDE.mdはUser Message扱い → 会話が進むほど効果減衰
- Code style → linters/hooks (100%) instead of CLAUDE.md (~70%)
- 詳細ルールは `.claude/rules/` に分離（pathsで条件付き読込）
- Anthropic内部チーム実績: 60-80行。HumanLayer: 60行以下
- Review and prune regularly. Treat it like production code.

### 3. Context window is your #1 resource

Everything you do should protect context quality:
- `/clear` between unrelated tasks
- Subagents for investigation (separate context)
- `/compact` with focus instructions
- `/btw` for throwaway questions
- Scope investigations narrowly

### 4. Explore → Plan → Implement → Verify

Don't let Claude jump to coding. For non-trivial tasks:
1. Explore the codebase in Plan Mode
2. Create a plan (edit with `Ctrl+G`)
3. Implement in Normal Mode with tests
4. Verify and commit

Skip planning only for one-sentence diffs.

### 5. Hooks for rules, Skills for knowledge

| Need | Tool | Compliance |
|------|------|------------|
| "Never edit migrations" | Hook (PreToolUse, exit 2) | 100% |
| "Our API uses kebab-case" | Skill (.claude/skills/) | High (on-demand) |
| "Always run lint" | Hook (PostToolUse) | 100% |
| "How to deploy" | Skill or CLAUDE.md | Advisory |

Rule of thumb: if zero exceptions → hook. If guidance → skill or CLAUDE.md.

### 6. The Two-Correction Rule

If you've corrected Claude twice on the same issue:
1. The context is polluted with failed approaches
2. `/clear` immediately
3. Write a better prompt with what you learned
4. A clean session always outperforms accumulated corrections

### 7. Treat Claude like a junior engineer with super speed

- Give clear constraints and success criteria
- Demand a plan before complex changes
- Require tests
- Review output
- Gate destructive actions

### 8. Prompt with WHY, not just WHAT

Bad: "fix the login bug"
Good: "Users report login fails after session timeout. Check auth flow in src/auth/,
      especially token refresh. Write a failing test, then fix it."

Include: symptom, location, constraints, verification method.

### 9. Multi-session for quality

- Writer session + Reviewer session (fresh context = unbiased review)
- Test writer + Implementation writer
- Research session → spec → Implementation session (clean context)

### 10. Automate the repetitive

- SessionStart hooks for environment setup
- PostToolUse hooks for auto-lint/format
- Skills for repeatable multi-step workflows
- Fan-out with `claude -p` for batch operations

---

## Quick Reference Card

### Session Commands
| Command | Purpose |
|---------|---------|
| `/clear` | Reset context (do this often!) |
| `/compact <focus>` | Compress with direction |
| `/rewind` or `Esc+Esc` | Restore checkpoint |
| `/btw` | Side question (no context cost) |
| `/effort low` | Reduce tokens for simple tasks |
| `/rename <name>` | Name session for later |
| `Esc` | Stop mid-action |
| `Shift+Tab` | Toggle Plan Mode |

### CLI Flags
| Flag | Purpose |
|------|---------|
| `-p "prompt"` | Non-interactive mode |
| `--continue` | Resume last session |
| `--resume` | Pick from recent sessions |
| `--allowedTools` | Scope permissions for batch |
| `--output-format json` | Structured output |
| `--permission-mode auto` | Classifier-based approval |

### File Locations
| File | Purpose |
|------|---------|
| `CLAUDE.md` | Project instructions (git) |
| `CLAUDE.local.md` | Personal project notes (gitignored) |
| `~/.claude/CLAUDE.md` | Global personal preferences |
| `.claude/settings.json` | Permissions, hooks config |
| `.claude/skills/*/SKILL.md` | On-demand knowledge |
| `.claude/agents/*.md` | Custom subagent definitions |
| `.mcp.json` | Project MCP servers (git) |
| `~/.claude/mcp.json` | Personal MCP servers |

---

## Decision Flowchart

```
Is it a code style rule?
  ├─ Yes → Use linter/formatter + hook. NOT CLAUDE.md.
  └─ No
      Is it a hard rule with zero exceptions?
        ├─ Yes → Use a Hook (PreToolUse, exit 2)
        └─ No
            Is it domain knowledge needed sometimes?
              ├─ Yes → Use a Skill (.claude/skills/)
              └─ No
                  Is it needed every session?
                    ├─ Yes → Put in CLAUDE.md (concisely)
                    └─ No → Don't persist it. Use in prompt.
```

---

## Sources

- [Best Practices - Claude Code Official Docs](https://code.claude.com/docs/en/best-practices)
- [Writing a good CLAUDE.md - HumanLayer](https://www.humanlayer.dev/blog/writing-a-good-claude-md)
- [CLAUDE.md運用の7原則 - Zenn](https://zenn.dev/imohuke/articles/claude-code-best-practices-2026)
- [Claude Code Best Practice - GitHub](https://github.com/shanraisshan/claude-code-best-practice)
- [Claude Code Setup After 4 Months](https://okhlopkov.com/claude-code-setup-mcp-hooks-skills-2026/)
- [Claude Code Extensions Guide - Morph](https://www.morphllm.com/claude-code-extensions)
- [Claude Code Best Practices - Ran the Builder](https://ranthebuilder.cloud/blog/claude-code-best-practices-lessons-from-real-projects/)
