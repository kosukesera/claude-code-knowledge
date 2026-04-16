# Anti-Patterns and Fixes

## 1. Kitchen Sink Session

**Symptom**: Start with one task, ask something unrelated, go back to first task.
Context is full of irrelevant information.

**Fix**: `/clear` between unrelated tasks. Always.

## 2. Correction Spiral

**Symptom**: Claude does something wrong, you correct, still wrong, correct again.
Context polluted with failed approaches.

**Fix**: After 2 failed corrections, `/clear` and write a better initial prompt
incorporating what you learned.

## 3. Over-Specified CLAUDE.md

**Symptom**: CLAUDE.md is too long. Claude ignores half of it.
Important rules get lost in noise.

**Fix**: Ruthlessly prune. If Claude already does it correctly without the instruction, delete it.
Convert enforceable rules to hooks.

## 4. Trust-Then-Verify Gap

**Symptom**: Plausible-looking implementation that doesn't handle edge cases.

**Fix**: Always provide verification (tests, scripts, screenshots).
If you can't verify it, don't ship it.

## 5. Infinite Exploration

**Symptom**: Ask Claude to "investigate" without scoping. Reads hundreds of files.

**Fix**: Scope narrowly or use subagents for exploration.

## 6. Linter in CLAUDE.md

**Symptom**: Writing code style rules (indentation, quotes, semicolons) in CLAUDE.md.

**Fix**: Use linters, formatters, and post-edit hooks.
LLMs are expensive and slow compared to deterministic tools.
CLAUDE.md compliance ~70% vs Hooks/Linters = 100%.

## 7. Copy-Paste Context

**Symptom**: Embedding code snippets in CLAUDE.md that become outdated.

**Fix**: Use `file:line` pointers or `@path` imports.
Let Claude read the current source of truth.

## 8. Auto-Generated CLAUDE.md

**Symptom**: Using `/init` output verbatim. Generic, verbose, low signal.

**Fix**: Manually craft. Each line has outsized impact.
Start from /init but aggressively prune.

## 9. Unattended Without Safety

**Symptom**: Running Claude autonomously without hooks or permission controls.

**Fix**: Set up:
- PreToolUse hooks to block dangerous operations
- `--allowedTools` for batch operations
- Auto mode for classifier-based safety
- Sandbox for OS-level isolation

## 10. Single Long Session for Everything

**Symptom**: One session lasting hours across multiple unrelated features.
Context degrades, Claude forgets earlier instructions.

**Fix**: 
- One task per session
- `/clear` between tasks
- `/rename` sessions by feature
- `--continue` / `--resume` to pick up specific work

## 11. Skipping Plan Mode for Complex Changes

**Symptom**: Jumping to code for multi-file changes. Solves the wrong problem.

**Fix**: Use Plan Mode for anything that:
- Touches multiple files
- Has unclear scope
- Involves unfamiliar code

Skip planning only for one-sentence diffs.

## 12. Ignoring Compaction Instructions

**Symptom**: After auto-compaction, Claude loses track of critical context.

**Fix**: Add to CLAUDE.md:
```
When compacting, always preserve: modified files list, test results, branch name, task state.
```
