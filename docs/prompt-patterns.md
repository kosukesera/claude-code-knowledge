# Effective Prompt Patterns

## Principle: Describe WHY, Not Just WHAT

Agentic systems perform best when they understand business goals, user context, and success criteria.
Command-style prompts ("do X") produce shallow results.

## Pattern 1: Scoped Task

Bad:
```
add tests for foo.py
```

Good:
```
Write a test for foo.py covering the edge case where the user is logged out. Avoid mocks.
```

## Pattern 2: Source-Directed

Bad:
```
why does ExecutionFactory have such a weird API?
```

Good:
```
Look through ExecutionFactory's git history and summarize how its API came to be.
```

## Pattern 3: Example-Referenced

Bad:
```
add a calendar widget
```

Good:
```
Look at how existing widgets are implemented on the home page. HotDogWidget.php is a good
example. Follow the pattern to implement a new calendar widget with month selection and
year pagination. Build from scratch without additional libraries.
```

## Pattern 4: Symptom + Location + Definition of Done

Bad:
```
fix the login bug
```

Good:
```
Users report login fails after session timeout. Check the auth flow in src/auth/,
especially token refresh. Write a failing test that reproduces the issue, then fix it.
```

## Pattern 5: Verification-Embedded

```
Implement validateEmail function.
Test cases: user@example.com=true, invalid=false, user@.com=false.
Run the tests after implementing.
```

Always embed how to verify within the prompt itself.

## Pattern 6: Interview Request

```
I want to build [brief description]. Interview me in detail using AskUserQuestion.
Ask about technical implementation, UI/UX, edge cases, and tradeoffs.
Don't ask obvious questions — dig into the hard parts I might not have considered.
Keep interviewing until we've covered everything, then write a spec to SPEC.md.
```

## Pattern 7: Subagent Delegation

```
Use subagents to investigate how our authentication system handles token refresh,
and whether we have any existing OAuth utilities I should reuse.
```

## Pattern 8: Rich Context Injection

- `@file.ts` — reference files directly
- Paste screenshots/images into prompt
- Give URLs for documentation
- `cat error.log | claude` — pipe data in
- "Read the test file and understand the pattern before implementing"

## Pattern 9: CLI Tool Discovery

```
Use 'foo-cli-tool --help' to learn about foo tool, then use it to solve A, B, C.
```

Claude is effective at learning unfamiliar CLI tools from their help output.

## Pattern 10: Exploratory (Intentionally Vague)

```
What would you improve in this file?
```

Vague prompts are useful when exploring — they surface things you wouldn't think to ask.
Use when you can afford to course-correct.

## Meta-Pattern: Treat Claude Like a Junior Engineer With Super Speed

- Give clear constraints
- Demand a plan
- Enforce tests
- Gate changes
- Review output
