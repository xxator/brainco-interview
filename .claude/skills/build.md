---
description: "Full orchestrated build - plan, divide, implement (TDD), test, review"
user_invocable: true
---

# /build - Full Orchestrated Build Workflow

Execute the complete agent team workflow for the given problem.

## Step 1: Plan Mode
- Enter plan mode immediately using `EnterPlanMode`
- Create a comprehensive plan covering:
  - Architecture & design decisions
  - API contracts (endpoints, request/response shapes)
  - Data models and types
  - AWS services needed (for LocalStack)
  - Test strategy (unit, integration, e2e)
  - File structure
- **WAIT for user to approve the plan before proceeding**
- If user has feedback, iterate on the plan

## Step 2: Shared Types & Interfaces
- Before spawning engineers, create shared type definitions in `src/types/`
- Define all interfaces that will be shared between tasks
- This prevents conflicts during parallel implementation

## Step 3: Infrastructure Setup
- Update `localstack/init-aws.sh` with required AWS resources
- Update `docker-compose.yml` if new services are needed
- Run `just up` to start LocalStack
- **If AI features are involved:**
  - Run `just ollama-up` and `just chroma-up` (or `just up-all` for everything)
  - Pull required models: `just ollama-pull llama3.2` and/or `just ollama-pull nomic-embed-text`
  - Verify with `just status-all`

## Step 4: Eng Manager - Task Decomposition
- Spawn the **Eng Manager** agent (`.claude/agents/eng-manager.md`, model: opus)
- Eng Manager analyzes the plan and breaks it into parallel tasks
- Each task gets a clear scope, file ownership, and interface contracts

## Step 5: Implementation (Parallel TDD)
- For **AI/ML tasks**: Spawn **ML Engineers** (`.claude/agents/ml-engineer.md`, model: sonnet)
  - ML Engineers consult `docs/ai-playbook.md` for implementation patterns
- For **standard backend tasks**: Spawn **Implementation Engineers** (`.claude/agents/impl-engineer.md`, model: sonnet)
- Use `isolation: "worktree"` for parallel engineers to avoid file conflicts
- Each engineer follows strict TDD: write tests FIRST, then implement
- Number of engineers determined by Eng Manager based on complexity

## Step 6: QA Validation
- Spawn **QA Engineer** (`.claude/agents/qa-engineer.md`, model: opus)
- QA reviews all tests for quality and coverage
- Runs integration tests against LocalStack
- Reports any gaps or issues

## Step 7: Devil's Advocate Review
- Spawn **Devil's Advocate** (`.claude/agents/devils-advocate.md`, model: opus)
- Reviews from business/product perspective
- Identifies blockers, risks, and considerations

## Step 8: Principal Engineer Final Review
- Spawn **Principal Engineer** (`.claude/agents/principal-engineer.md`, model: opus)
- Final architecture and code quality review
- Signs off or requests changes

## Step 9: Iterate
- If any agent found issues, fix them and re-validate
- Run full test suite: `npm test`
- Confirm LocalStack integration: `npm run test:integration`
