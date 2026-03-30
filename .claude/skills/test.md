---
description: "Run QA Engineer to validate tests, coverage, and LocalStack integration"
user_invocable: true
---

# /test - QA Validation Workflow

Run comprehensive test validation with the QA Engineer.

## Step 1: Ensure LocalStack is Running
- Check if LocalStack is running: `just status`
- If not running, start it: `just up`

## Step 2: Run Test Suite
```bash
npm test                  # All tests
npm run test:coverage     # Coverage report
```

## Step 3: QA Engineer Review
Spawn the **QA Engineer** agent (`.claude/agents/qa-engineer.md`, model: opus) to:
- Review test quality and coverage
- Identify missing test cases
- Validate integration tests hit LocalStack correctly
- Check for test anti-patterns
- Ensure TDD discipline was followed

## Step 4: Report
Present the QA Engineer's findings:
- Test coverage summary
- Missing test cases (prioritized)
- Test quality issues
- Recommendations

Ask the user if they want to address any findings.
