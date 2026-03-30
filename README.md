# Claude Node.js Interview Boilerplate

Node.js/Express/TypeScript boilerplate for AI-assisted coding interviews, powered by a multi-agent Claude Code team.

## What's Inside

### Multi-Agent Team
| Agent | Model | Role |
|-------|-------|------|
| Principal Engineer | opus | Architecture, code review, final approval |
| Eng Manager | opus | Task decomposition, coordinates engineers |
| Implementation Engineer (xN) | sonnet | Backend implementation (TDD) |
| ML Engineer (xN) | sonnet | AI/ML implementation (TDD) |
| QA Engineer | opus | Test validation, coverage |
| Devil's Advocate | opus | Business/product perspective |

### Skills (Slash Commands)
- `/build` — Full orchestrated workflow: plan → divide → implement → test → review
- `/ai` — AI feature workflow with ML Engineer
- `/review` — Principal Engineer + Devil's Advocate review
- `/test` — QA Engineer validation

### AI Playbook (`docs/ai-playbook.md`)
Production-ready patterns with code examples:
- **RAG** — Chunking, embeddings, ChromaDB, hybrid search, reranking
- **Tool Calling** — OpenAI SDK function calling, execution loop
- **Agents** — ReAct, router agent, plan-and-execute
- **Structured Output** — Zod + JSON mode, retry-on-validation
- **Streaming** — Express SSE, OpenAI SDK streaming
- **Conversation Memory** — Rolling window, summarization, DynamoDB
- **Guardrails** — Input/output validation, rate limiting

### Infrastructure
- **LocalStack** — Local AWS (S3, DynamoDB, SQS, SNS, Lambda)
- **Ollama** — Local LLM server (llama3.2, nomic-embed-text)
- **ChromaDB** — Local vector database
- **Docker Compose** — All services in one command

## Quick Start

```bash
# Install dependencies
npm install

# Start all infrastructure
just up-all

# Pull AI models
just ollama-pull llama3.2
just ollama-pull nomic-embed-text

# Run dev server
npm run dev

# Run tests
npm test
```

## Infrastructure Commands

```bash
# LocalStack
just up / just down / just status

# Ollama
just ollama-up / just ollama-pull <model> / just ollama-list

# ChromaDB
just chroma-up / just chroma-status / just chroma-list

# Everything
just up-all / just down-all / just status-all
```

## Workflow

1. **Plan First** — Claude enters plan mode for every task. No coding without an approved plan.
2. **TDD Always** — Tests are written before implementation. Red → Green → Refactor.
3. **Local Testing** — All services run locally via Docker. No cloud dependencies.
4. **Ask, Don't Guess** — Claude prompts you for architectural and business decisions.

## Tech Stack

- **Runtime**: Node.js + TypeScript
- **Framework**: Express.js
- **Testing**: Jest + Supertest
- **AI SDK**: OpenAI (pointed at Ollama for local dev)
- **Vector DB**: ChromaDB
- **AWS**: LocalStack
- **Infra**: Docker Compose + just

## Project Structure

```
src/
  app.ts                  # Express app setup
  config/                 # Environment configuration
  routes/                 # Route handlers
  middleware/             # Error handling, validation
  services/ai/           # AI client factory, types, interfaces
  types/                  # Shared TypeScript types
tests/
  unit/                   # Unit tests
  integration/            # Integration tests (LocalStack, ChromaDB)
  e2e/                    # End-to-end tests
docs/
  ai-playbook.md          # AI/ML implementation cookbook
.claude/
  agents/                 # Agent definitions (6 agents)
  skills/                 # Slash command skills (4 skills)
```
