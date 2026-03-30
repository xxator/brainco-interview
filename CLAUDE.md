# Interview Boilerplate - Claude Code Guide

## Project Overview
Node.js/Express/TypeScript backend project for AI-assisted coding interviews. This project uses LocalStack for local AWS service emulation and follows strict TDD practices.

## Tech Stack
- **Runtime**: Node.js + TypeScript
- **Framework**: Express.js
- **Testing**: Jest + Supertest
- **Infrastructure**: LocalStack (local AWS), Ollama (local LLM), ChromaDB (vector store), Docker Compose
- **AI SDK**: OpenAI SDK (pointed at Ollama for local dev)
- **Build**: tsx (dev), tsc (build)

## Critical Rules (NEVER violate)

### 1. PLAN FIRST - ALWAYS
- **For ANY new problem/feature/task**: Enter plan mode immediately using `EnterPlanMode`
- Stay in plan mode until the user explicitly says they are satisfied with the plan
- The plan must include: architecture decisions, file structure, API contracts, test strategy, and LocalStack services needed
- **NEVER start coding without an approved plan**

### 2. ASK THE USER - NEVER GUESS
Prompt the user for decisions on:
- Architectural choices (database selection, caching strategy, queue vs sync)
- API contract design (endpoints, request/response shapes)
- Business logic ambiguities
- Trade-offs between approaches (speed vs correctness, simple vs scalable)
- Any assumption that could be wrong
- Which AWS services to use
- **When in doubt, ASK. Do not assume.**

### 3. TDD - TEST FIRST, ALWAYS
The workflow is strictly:
1. Write failing test(s) that define the expected behavior
2. Run tests - confirm they FAIL (red)
3. Write minimum code to make tests pass (green)
4. Refactor while keeping tests green
5. Never skip this cycle

### 4. LOCALSTACK - TEST EVERYTHING LOCALLY
- All AWS services must be emulated via LocalStack
- Docker Compose must be used to run LocalStack
- Integration tests must hit LocalStack, never real AWS
- Initialize LocalStack resources via `localstack/init-aws.sh`
- Use endpoint override: `http://localhost:4566`

### 5. KEEP CLAUDE.md FILES UP TO DATE - ALWAYS
Every directory has a `CLAUDE.md` that acts as a local index. **After ANY file change, you MUST update the relevant CLAUDE.md**:
- **Add a file** → Add it to the directory's CLAUDE.md (file table, exports, description)
- **Modify a file** → Update exports, interfaces, or behavior described in CLAUDE.md
- **Delete a file** → Remove it from the directory's CLAUDE.md
- **Add a route** → Update `src/routes/CLAUDE.md` AND `src/CLAUDE.md` (middleware chain)
- **Add a test** → Update `tests/CLAUDE.md`
- **Add LocalStack resources** → Update `localstack/CLAUDE.md`
- **Add config** → Update `src/config/CLAUDE.md` AND `.env.example`

This is critical — CLAUDE.md files are the primary way agents navigate the codebase without re-indexing. Stale CLAUDE.md files defeat their purpose.

**Directory CLAUDE.md locations:**
```
CLAUDE.md                    # Root — project overview, rules, agent team
src/CLAUDE.md                # Source overview, app structure, adding routes
src/config/CLAUDE.md         # Config shape, all env vars
src/routes/CLAUDE.md         # Route handlers, endpoints
src/middleware/CLAUDE.md     # Middleware, error handling
src/services/CLAUDE.md       # Service layer conventions
src/services/ai/CLAUDE.md   # AI services, interfaces, factories
src/types/CLAUDE.md          # Shared TypeScript types
tests/CLAUDE.md              # Test structure, existing tests, conventions
docs/CLAUDE.md               # Reference documentation index
localstack/CLAUDE.md         # AWS resource initialization
```

## Agent Team Architecture

This project uses a multi-agent team. The orchestration flow is:

```
User Problem
    |
    v
[Plan Mode] -- User approves plan -->
    |
    v
[Principal Engineer] -- Reviews & refines plan -->
    |
    v
[Eng Manager] -- Breaks plan into tasks, assigns to impl engineers -->
    |
    v
[Implementation Engineers x N] -- Build in parallel (TDD) -->
    |
    v
[QA Engineer] -- Validates tests, coverage, integration tests -->
    |
    v
[Devil's Advocate] -- Challenges from business/product perspective -->
    |
    v
[Principal Engineer] -- Final review & approval -->
    |
    v
Done (or iterate)
```

### Agent Roles

| Agent | Model | Role |
|-------|-------|------|
| Principal Engineer | opus | Architecture, code review, final approval, technical leadership |
| Eng Manager | opus | Task decomposition, coordination, spawning impl/ML engineers |
| Implementation Engineer (xN) | sonnet | Write code following TDD, implement assigned tasks |
| ML Engineer (xN) | sonnet | AI/ML implementation: RAG, tool calling, agents, streaming (TDD) |
| QA Engineer | opus | Test strategy, test validation, integration testing, coverage |
| Devil's Advocate | opus | Business/product perspective, challenge assumptions, edge cases |

### How to Use the Team

**Option 1: Full orchestrated build** - Use `/build` skill
**Option 2: AI feature build** - Use `/ai` skill (routes AI tasks to ML Engineer)
**Option 3: Manual agent invocation** - Spawn agents individually via Agent tool

### Spawning Implementation Engineers
The Eng Manager determines how many implementation engineers to spawn based on task complexity:
- Simple task (1 file, 1 concern): 1 engineer
- Medium task (2-3 files, related concerns): 2 engineers
- Complex task (4+ files, multiple concerns): 3-4 engineers
- Engineers work in isolated worktrees to avoid conflicts

## Project Structure

```
src/
  index.ts          # Entry point - starts server
  app.ts            # Express app setup (middleware, routes)
  config/           # Configuration (env vars, AWS config, AI config)
  routes/           # Express route handlers
  middleware/       # Express middleware
  services/         # Business logic & AWS service wrappers
    ai/             # AI service skeletons (OpenAI client, types, interfaces)
  types/            # TypeScript type definitions
tests/
  setup.ts          # Jest setup (LocalStack connection, cleanup)
  unit/             # Unit tests (no external deps)
  integration/      # Integration tests (hit LocalStack, ChromaDB)
  e2e/              # End-to-end tests (full request lifecycle)
localstack/
  init-aws.sh       # LocalStack resource initialization script
docs/
  ai-playbook.md    # AI/ML implementation cookbook (RAG, tools, agents, streaming)
```

## Commands

```bash
# Development
npm run dev              # Start dev server with hot reload
npm run build            # Compile TypeScript
npm start                # Run compiled JS

# Testing
npm test                 # Run all tests
npm run test:unit        # Run unit tests only
npm run test:integration # Run integration tests (requires LocalStack)
npm run test:watch       # Run tests in watch mode
npm run test:coverage    # Run tests with coverage report

# LocalStack (via just)
just up                  # Start LocalStack + init resources
just down                # Stop LocalStack
just reset               # Destroy and recreate LocalStack
just status              # Check LocalStack health
just logs                # Tail LocalStack logs

# Ollama - Local LLM (via just)
just ollama-up           # Start Ollama
just ollama-pull llama3.2  # Pull a model
just ollama-list         # List downloaded models
just ollama-status       # Check Ollama health

# ChromaDB - Vector Store (via just)
just chroma-up           # Start ChromaDB
just chroma-status       # Check ChromaDB health
just chroma-list         # List collections

# All Services
just up-all              # Start LocalStack + Ollama + ChromaDB
just down-all            # Stop everything
just status-all          # Check all services
```

## Environment Variables

```
NODE_ENV=development
PORT=3000
AWS_REGION=us-east-1
AWS_ACCESS_KEY_ID=test
AWS_SECRET_ACCESS_KEY=test
AWS_ENDPOINT=http://localhost:4566

# AI (Ollama local defaults)
OPENAI_API_KEY=ollama
OPENAI_BASE_URL=http://localhost:11434/v1
AI_MODEL=llama3.2
EMBEDDING_MODEL=nomic-embed-text
AI_MAX_TOKENS=4096
CHROMADB_URL=http://localhost:8000
```

## Code Conventions
- Use async/await, never raw promises with .then()
- Use explicit TypeScript types, avoid `any`
- Error handling: use custom error classes extending base AppError
- Use dependency injection for services (pass AWS/OpenAI clients, not create internally)
- Keep route handlers thin - business logic goes in services/
- Use environment variables for all configuration via config/index.ts
- Use named exports, not default exports

## AI/ML Reference
- **Playbook**: `docs/ai-playbook.md` — comprehensive cookbook for all AI patterns
- **Service skeletons**: `src/services/ai/` — OpenAI client factory, type definitions, interfaces
- **ML Engineer agent**: Spawned by Eng Manager for AI tasks, consults the playbook
- All AI code uses the OpenAI SDK pointed at Ollama (`http://localhost:11434/v1`)
- Always validate LLM output with Zod schemas
- Always use `createOpenAIClient()` factory — never construct clients directly
- Always set max iterations for agent loops
