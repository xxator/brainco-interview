---
description: "AI feature implementation - invokes ML Engineer for RAG, tool calling, agents, streaming"
user_invocable: true
---

# /ai - AI Feature Implementation Workflow

Implement AI/ML features using the ML Engineer agent and the AI playbook.

## Step 1: Identify AI Pattern
Determine which AI pattern is needed:
- **RAG**: User asks about document search, knowledge base, Q&A over documents
- **Tool Calling**: LLM needs to interact with APIs, databases, or external services
- **Agents**: Multi-step autonomous task execution
- **Structured Output**: Extract typed data from text
- **Streaming**: Real-time response delivery
- **Conversation Memory**: Multi-turn chat with history

## Step 2: Infrastructure Check
- Run `just status-all` to check which services are running
- If AI features are needed: `just ollama-up` and/or `just chroma-up`
- For RAG: ensure embedding model is pulled: `just ollama-pull nomic-embed-text`
- For chat: ensure chat model is pulled: `just ollama-pull llama3.2`

## Step 3: Plan Mode
- Enter plan mode using `EnterPlanMode`
- Consult the AI playbook (`docs/ai-playbook.md`) for the relevant pattern
- Define the architecture, API contracts, and test strategy
- **WAIT for user approval**

## Step 4: Implementation
- Spawn **ML Engineer** agents (`.claude/agents/ml-engineer.md`, model: sonnet) for AI tasks
- Use `isolation: "worktree"` for parallel work
- ML Engineer follows strict TDD: write tests first, then implement
- For non-AI tasks in the same feature, use Implementation Engineers

## Step 5: Validation
- Spawn **QA Engineer** to validate tests and coverage
- Ensure integration tests hit real ChromaDB/Ollama (not mocks)
- Run full test suite: `npm test`

## Step 6: Review
- Spawn **Devil's Advocate** for business/product review of AI features
- Spawn **Principal Engineer** for final technical review
