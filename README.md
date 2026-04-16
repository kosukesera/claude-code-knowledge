# Claude Code Knowledge Base

Claude Code の活用知見・ベストプラクティスを集約したリポジトリ。
2026年4月時点の公式ドキュメント・コミュニティ知見をベースに整理。

## Setup

```bash
git clone <this-repo> ~/claude-code-knowledge
cd ~/claude-code-knowledge
bash setup.sh
```

This creates symlinks in `~/.claude/skills/` so skills are available from any project.

## Structure

```
claude-code-knowledge/
├── docs/                          # Knowledge base documents
│   ├── best-practices-summary.md  # Top 10 practices + quick reference
│   ├── claude-md-guide.md         # CLAUDE.md writing guide
│   ├── workflow-patterns.md       # Explore → Plan → Implement → Verify
│   ├── hooks-skills-mcp.md        # Hooks / Skills / MCP / Subagents
│   ├── context-management.md      # Context window strategies
│   ├── prompt-patterns.md         # Effective prompt patterns
│   └── anti-patterns.md           # Common failures and fixes
├── skills/                        # Claude Code skills (symlinked)
│   ├── md-review/SKILL.md         # /md-review — audit project CLAUDE.md
│   └── cc-update/SKILL.md         # /cc-update — monthly knowledge refresh
├── setup.sh                       # Install symlinks on a new machine
└── README.md
```

## Skills

| Skill | Usage | Purpose |
|-------|-------|---------|
| `/md-review` | Run from any project | Audit CLAUDE.md, propose slim-down + rules/skills split |
| `/cc-update` | Run monthly | Refresh knowledge base with latest web sources |

## Sources

- [Best Practices - Claude Code Docs](https://code.claude.com/docs/en/best-practices)
- [Writing a good CLAUDE.md - HumanLayer](https://www.humanlayer.dev/blog/writing-a-good-claude-md)
- [100行より35行が効く理由 - Qiita](https://qiita.com/nogataka/items/d6c83ea50b82e1c2602c)
- [CLAUDE.md運用のベストプラクティス - Zenn](https://zenn.dev/imohuke/articles/claude-code-best-practices-2026)
- [Claude Code Best Practice - GitHub](https://github.com/shanraisshan/claude-code-best-practice)
- [My Claude Code Setup After 4 Months](https://okhlopkov.com/claude-code-setup-mcp-hooks-skills-2026/)
- [Claude Code Extensions Guide - Morph](https://www.morphllm.com/claude-code-extensions)

## Update Log

- 2026-04-16: Initial knowledge base created
