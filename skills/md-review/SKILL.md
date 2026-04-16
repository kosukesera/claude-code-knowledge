---
name: md-review
description: Audit and improve the current project's CLAUDE.md against best practices. Run from any project directory.
disable-model-invocation: true
---

# CLAUDE.md Review & Improvement

Audit the current project's CLAUDE.md and suggest improvements. $ARGUMENTS

## Step 0: Locate Knowledge Base

Find the knowledge base directory by resolving this skill's symlink origin:

```bash
# Resolve symlink to find the repo location
SKILL_REAL=$(readlink -f ~/.claude/skills/md-review/SKILL.md 2>/dev/null || echo "")
if [ -n "$SKILL_REAL" ]; then
  KB_DIR=$(dirname $(dirname $(dirname "$SKILL_REAL")))/docs
else
  # Fallback: check common locations
  for dir in ~/claude-code-knowledge/docs ~/repos/claude-code-knowledge/docs; do
    [ -d "$dir" ] && KB_DIR="$dir" && break
  done
fi
echo "Knowledge base: $KB_DIR"
```

Run the above script to determine KB_DIR. Then read these files:
- `$KB_DIR/best-practices-summary.md`
- `$KB_DIR/claude-md-guide.md`
- `$KB_DIR/anti-patterns.md`

## Step 1: Analyze Current State

Read the project's CLAUDE.md (and CLAUDE.local.md if exists). Also check:
- `.claude/settings.json` (hooks config)
- `.claude/skills/` (existing skills)
- `.claude/rules/` (existing rules)
- `.claude/agents/` (existing agents)

## Step 2: Score & Report

Output a diagnostic report:

```
## CLAUDE.md Diagnostic Report

**Project**: [name]
**Lines**: [count] (target: 35-80)
**Score**: [A/B/C/D/F]

### Line Budget
- Current: [N] lines
- Over budget by: [N] lines (or "Within budget")

### Content Audit
For each section, classify as:
- ✅ KEEP — essential, can't be inferred from code
- 🔄 MOVE → rules/ — file-type-specific, not needed every session
- 🔄 MOVE → skills/ — repeatable workflow or domain knowledge
- 🔄 MOVE → docs/ — detailed specs, data models, design tokens
- ❌ CUT — Claude can infer this, or linters handle it

### Anti-Patterns Found
List any matches from anti-patterns.md

### Proposed CLAUDE.md (target: ≤50 lines)
Write a condensed version containing only:
1. Project one-liner (1-2 lines)
2. Tech stack with versions (4-5 lines)
3. Key commands table (5-6 lines)
4. Directory overview (3-5 lines, brief)
5. Behavioral rules / traps (5-10 lines, trigger→action format)

### Proposed .claude/rules/ Files
For each rule file, show: filename, paths filter, and content.

### Proposed .claude/skills/ Files
For any repeatable workflows found in the current CLAUDE.md.

### Migration Checklist
- [ ] Create .claude/rules/ files
- [ ] Create .claude/skills/ files (if any)
- [ ] Move detailed docs to docs/
- [ ] Replace CLAUDE.md with condensed version
- [ ] Verify: run a test prompt to check Claude still follows key rules
```

## Step 3: Wait for Approval

Present the report and **wait for user approval** before making any changes.
Do NOT edit any files until the user explicitly says to proceed.

## Step 4: Execute (only after approval)

Apply the approved changes:
1. Create `.claude/rules/` files with appropriate `paths` filters
2. Create `.claude/skills/` files if proposed
3. Move detailed content to `docs/` if proposed
4. Replace CLAUDE.md with the condensed version
5. Show a before/after line count summary
