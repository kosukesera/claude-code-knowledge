# Hooks, Skills, MCP, Subagents Guide

## Feature Selection Matrix

| Goal | Use |
|------|-----|
| Enforce rules with zero exceptions | **Hooks** (deterministic, 100% compliance) |
| Reusable domain knowledge/workflows | **Skills** (loaded on demand) |
| Connect external services | **MCP Servers** |
| Isolated exploration/review | **Subagents** |
| Bundled integrations | **Plugins** |

Key insight: **CLAUDE.md compliance ~70%, Hooks compliance = 100%**

---

## Hooks

Shell commands that fire automatically at specific points in Claude's workflow.
Unlike CLAUDE.md (advisory), hooks are **deterministic**.

### Configuration

In `.claude/settings.json`:

```json
{
  "hooks": {
    "PreToolUse": [
      {
        "matcher": "Edit",
        "command": "bash .claude/hooks/pre-edit.sh"
      }
    ],
    "PostToolUse": [
      {
        "matcher": "Edit",
        "command": "bash .claude/hooks/post-edit-lint.sh"
      }
    ],
    "SessionStart": [
      {
        "command": "bash .claude/hooks/session-start.sh"
      }
    ]
  }
}
```

### Hook Events

| Event | Fires When | Use Case |
|-------|-----------|----------|
| `PreToolUse` | Before a tool runs | Block dangerous operations |
| `PostToolUse` | After a tool runs | Auto-lint, auto-format |
| `SessionStart` | Session begins | Environment setup |
| `PreCommit` | Before git commit | Validate changes |

### Exit Codes

- `exit 0` — allow the action
- `exit 2` — **block** the action (Claude sees the block)

### Examples

```bash
# Block edits to sensitive files
#!/bin/bash
if echo "$CLAUDE_TOOL_INPUT" | grep -qE 'migrations/|\.env'; then
  echo "BLOCKED: Cannot edit migration or env files"
  exit 2
fi

# Auto-lint after every file edit
#!/bin/bash
npx eslint --fix "$CLAUDE_FILE_PATH"

# Block sensitive file commits
#!/bin/bash
if git diff --cached --name-only | grep -qE '\.(env|key|pem)$'; then
  echo "BLOCKED: Attempting to commit sensitive files"
  exit 1
fi
```

### SessionStart Hook (2026 Must-Have)

Auto-setup environment on every session start:

```bash
#!/bin/bash
# Activate venv, check dependencies, verify services
source .venv/bin/activate
pip install -q -r requirements.txt
docker compose ps --quiet || echo "WARNING: Docker services not running"
```

---

## Skills

Markdown files in `.claude/skills/` — no SDK, no build step.
Claude loads them **on demand** when relevant, keeping context clean.

### Structure

```
.claude/skills/
  api-conventions/
    SKILL.md
  fix-issue/
    SKILL.md
```

### SKILL.md Format

```markdown
---
name: api-conventions
description: REST API design conventions for our services
---
# API Conventions
- Use kebab-case for URL paths
- Use camelCase for JSON properties
- Always include pagination for list endpoints
```

### Invokable Skills (Workflows)

```markdown
---
name: fix-issue
description: Fix a GitHub issue
disable-model-invocation: true
---
Analyze and fix the GitHub issue: $ARGUMENTS.

1. Use `gh issue view` to get the issue details
2. Search the codebase for relevant files
3. Implement the fix
4. Write and run tests
5. Create a descriptive commit
6. Push and create a PR
```

Run: `/fix-issue 1234`

`disable-model-invocation: true` = manual trigger only (for side-effect workflows).

### Tips

- If a workflow is repeatable, multi-step, or expensive to get wrong → make it a skill
- Team-important skills → commit to repo
- Typical skill: 200+ lines with SQL templates, API endpoints, common mistakes

---

## MCP Servers

External programs exposing tools/resources/prompts over a standardized protocol.

### Configuration Locations

| Location | Scope | Git |
|----------|-------|-----|
| `~/.claude/mcp.json` | User-global (personal tools) | No |
| `.mcp.json` | Project-local (team tools) | Yes |

### .mcp.json Format

```json
{
  "mcpServers": {
    "service-name": {
      "command": "npx",
      "args": ["package-name"],
      "env": { "TOKEN": "${ENV_VAR}" }
    }
  }
}
```

### CLI Management

```bash
claude mcp add <name> <command> [args...]
claude mcp list
claude mcp remove <name>
```

### Tips

- Disable unused MCP servers to reduce noise
- Tool Search loads tools on demand — not all upfront
- Project `.mcp.json` for team tools, global for personal

---

## Subagents

Run in their own context with their own tools. Report back summaries.

### Definition

```markdown
# .claude/agents/security-reviewer.md
---
name: security-reviewer
description: Reviews code for security vulnerabilities
tools: Read, Grep, Glob, Bash
model: opus
---
You are a senior security engineer. Review code for:
- Injection vulnerabilities
- Authentication flaws
- Secrets in code
- Insecure data handling
```

### Usage

```
Use a subagent to investigate how our auth system handles token refresh.
```

### Why Subagents Matter

- Context is the #1 constraint
- Research reads lots of files → fills your context
- Subagents explore in separate context, return summaries
- Great for: investigation, code review, verification after implementation
