# Context Window Management

## Why This Matters

Context window = the most important resource to manage.
LLM performance degrades as context fills. Claude may "forget" earlier instructions.

## Token Budget Awareness

Everything consumes context:
- Every message you send
- Every file Claude reads
- Every command output
- CLAUDE.md contents
- MCP tool definitions

## Strategies

### 1. /clear Between Unrelated Tasks

The single most impactful habit. Accumulated irrelevant context degrades all output.

```
/clear
```

### 2. Targeted Compaction

```
/compact Focus on the API changes
```

Custom compaction preserves what you specify while freeing space.

In CLAUDE.md, add:
```
When compacting, always preserve the full list of modified files and any test commands.
```

### 3. Partial Rewind

`Esc+Esc` or `/rewind` → select checkpoint → **Summarize from here**
Condenses from that point forward, keeps earlier context intact.

### 4. Side Questions with /btw

```
/btw what's the syntax for TypeScript generics again?
```
Answer appears in overlay, never enters context history.

### 5. Subagents for Investigation

Delegate research to subagents:
```
Use subagents to investigate how our auth system works.
```
They explore in separate context, return only summaries.

### 6. Scoped Investigation

Bad: "investigate the codebase"
Good: "read src/auth/tokenRefresh.ts and explain the refresh flow"

Unscoped exploration reads hundreds of files → fills context fast.

### 7. /effort for Simple Tasks

```
/effort low
```
Use lower effort for trivial tasks to reduce token consumption.

### 8. Status Line Monitoring

Configure status line to show context usage:
```json
{
  "statusLine": "tokens: {context_tokens}/{max_tokens} ({context_percentage}%)"
}
```

## The "Two Corrections" Rule

If you've corrected Claude more than twice on the same issue:
1. Context is cluttered with failed approaches
2. `/clear` and start fresh
3. Write a better prompt incorporating what you learned

A clean session with a better prompt **always** outperforms a long session with accumulated corrections.

## Session Continuity

```bash
claude --continue    # Resume most recent
claude --resume      # Pick from recent sessions
/rename oauth-migration   # Name sessions descriptively
```

## Compaction Survival Guide

When auto-compaction triggers, Claude summarizes what matters most:
- Code patterns
- File states
- Key decisions

To ensure critical info survives, specify in CLAUDE.md what to preserve.
