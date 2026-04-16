# Workflow Patterns

## Core Workflow: Research -> Plan -> Execute -> Review -> Ship

All major workflows converge on this pattern.

## 1. Explore-Plan-Implement-Commit

The recommended 4-phase workflow:

### Phase 1: Explore (Plan Mode)
```
read /src/auth and understand how we handle sessions.
```
- Use Plan Mode (`Shift+Tab`) to explore without changes
- Claude reads files and answers questions only

### Phase 2: Plan (Plan Mode)
```
I want to add Google OAuth. What files need to change? Create a plan.
```
- `Ctrl+G` to open plan in editor for direct editing
- Ask for detailed implementation plan before coding

### Phase 3: Implement (Normal Mode)
```
Implement the OAuth flow from your plan. Write tests for the callback handler,
run the test suite and fix any failures.
```
- Switch back to Normal Mode
- Always include verification step

### Phase 4: Commit
```
commit with a descriptive message and open a PR
```

### When to Skip Planning
- Fix is small (typo, log line, rename)
- You could describe the diff in one sentence
- Scope is clear and contained

## 2. Writer/Reviewer Pattern (Multi-Session)

| Session A (Writer) | Session B (Reviewer) |
|---------------------|----------------------|
| Implement feature | — |
| — | Review the implementation. Look for edge cases. |
| Address review feedback | — |

Fresh context improves review — Claude won't be biased toward code it just wrote.

## 3. Interview-Driven Development

For larger features, have Claude interview you first:

```
I want to build [brief description]. Interview me in detail using the
AskUserQuestion tool.
Ask about technical implementation, UI/UX, edge cases, concerns, and tradeoffs.
Keep interviewing until we've covered everything, then write a complete spec to SPEC.md.
```

Then start a fresh session to execute the spec.

## 4. Fan-Out Pattern (Batch Operations)

For large migrations across many files:

```bash
# Step 1: Generate task list
claude -p "list all Python files that need migrating" > files.txt

# Step 2: Process in parallel
for file in $(cat files.txt); do
  claude -p "Migrate $file from React to Vue. Return OK or FAIL." \
    --allowedTools "Edit,Bash(git commit *)"
done
```

## 5. Test-First Pattern

Session A writes tests, Session B writes implementation:

```
# Session A
Write comprehensive tests for [feature] based on [spec].

# Session B
Implement [feature] to pass all tests in [test file].
```

## 6. Verification-Driven Development

Always provide verification criteria:

| Bad | Good |
|-----|------|
| "implement email validation" | "write validateEmail. test: user@example.com=true, invalid=false. run tests after" |
| "make the dashboard look better" | "[screenshot] implement this design. screenshot result and compare" |
| "the build is failing" | "build fails with [error]. fix and verify. address root cause, don't suppress" |

## 7. Session Management

- `/clear` between unrelated tasks
- `/compact <focus>` to compress with direction
- `Esc` to stop mid-action (context preserved)
- `Esc+Esc` or `/rewind` to restore checkpoints
- `claude --continue` to resume last session
- `/rename` sessions descriptively ("oauth-migration")
- `/btw` for side questions that don't enter context
