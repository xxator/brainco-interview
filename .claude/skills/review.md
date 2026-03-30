---
description: "Run code review with Principal Engineer and Devil's Advocate"
user_invocable: true
---

# /review - Code Review Workflow

Run a comprehensive review of the current implementation.

## Step 1: Principal Engineer Review
Spawn the **Principal Engineer** agent (`.claude/agents/principal-engineer.md`, model: opus) to review:
- Architecture and design patterns
- Code quality and TypeScript best practices
- Security vulnerabilities
- Error handling
- Test quality

Provide the agent with the list of changed/new files and the original plan context.

## Step 2: Devil's Advocate Review
Spawn the **Devil's Advocate** agent (`.claude/agents/devils-advocate.md`, model: opus) to review:
- Business logic completeness
- Missing edge cases from user perspective
- Production readiness
- API design from consumer perspective

Run both reviews in parallel since they are independent.

## Step 3: Consolidate Feedback
Collect feedback from both agents and present to the user:
- **BLOCKERS**: Must fix before proceeding
- **RISKS**: Should fix, not blocking
- **CONSIDERATIONS**: Future improvements

Ask the user which items to address.
