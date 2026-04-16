---
name: cc-update
description: Update the Claude Code knowledge base with latest best practices from web sources. Monthly maintenance skill.
disable-model-invocation: true
---

# Claude Code Knowledge Base Update

Update the knowledge base with the latest best practices. $ARGUMENTS

## Step 0: Locate Knowledge Base

Find the knowledge base directory by resolving this skill's symlink origin:

```bash
SKILL_REAL=$(readlink -f ~/.claude/skills/cc-update/SKILL.md 2>/dev/null || echo "")
if [ -n "$SKILL_REAL" ]; then
  KB_DIR=$(dirname $(dirname $(dirname "$SKILL_REAL")))/docs
else
  for dir in ~/claude-code-knowledge/docs ~/repos/claude-code-knowledge/docs; do
    [ -d "$dir" ] && KB_DIR="$dir" && break
  done
fi
echo "Knowledge base: $KB_DIR"
```

Run the above to find KB_DIR, then read `$KB_DIR/README.md` (one level up from docs/) to understand the structure.

## Step 1: Research Latest Information

Search the web for recent Claude Code updates and best practices:

1. **Official docs**: Search "Claude Code best practices site:code.claude.com" for updates
2. **Community (EN)**: Search "Claude Code CLAUDE.md tips best practices {current_year}"
3. **Community (JA)**: Search "Claude Code ベストプラクティス CLAUDE.md {current_year}"
4. **New features**: Search "Claude Code new features changelog {current_year}"
5. **Hooks/Skills/MCP**: Search "Claude Code hooks skills MCP advanced {current_year}"

## Step 2: Diff Against Existing Knowledge

For each piece of new information found:
- Check if it's already covered in the existing docs/ files
- Check if existing advice has been superseded or corrected
- Identify genuinely new patterns, features, or recommendations

## Step 3: Report Changes

Present a summary before editing:

```
## Knowledge Base Update Report

**Date**: [today]
**Sources checked**: [count]

### New Information Found
- [item]: [source URL] → affects [which file]

### Outdated Information to Correct
- [file]: [what changed] — [old] → [new]

### No Changes Needed
- [file]: still current
```

## Step 4: Wait for Approval

**Do NOT edit files until the user confirms.** Present the report and wait.

## Step 5: Apply Updates (after approval)

1. Update affected files in `$KB_DIR/`
2. Update README.md sources list if new sources were used
3. Add an update log entry at the bottom of README.md:

```markdown
## Update Log
- [YYYY-MM-DD]: [brief summary of changes]
```
