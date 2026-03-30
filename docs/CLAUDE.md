# docs/

Reference documentation for the project.

## Files

| File | Purpose |
|------|---------|
| `ai-playbook.md` | AI/ML implementation cookbook — RAG, tool calling, agents, streaming, structured output, memory, guardrails, testing patterns. ~800 lines with production-ready code examples using OpenAI SDK + Ollama |

## Usage
- ML Engineer agent references this playbook for all AI implementations
- Code examples use OpenAI SDK pointed at Ollama (`http://localhost:11434/v1`)
- All patterns include: architecture, code examples, Ollama-specific notes, gotchas

## Playbook Sections
1. Setup & Configuration
2. RAG (chunking, embeddings, ChromaDB, hybrid search, reranking)
3. Tool Calling (OpenAI SDK function calling, execution loop)
4. Agentic Patterns (ReAct, router, plan-and-execute, human-in-the-loop)
5. Structured Output (Zod + JSON mode, retry-on-validation)
6. Streaming (Express SSE, OpenAI streaming)
7. Conversation Memory (rolling window, summarization, DynamoDB)
8. Guardrails (input/output validation, rate limiting)
9. Testing AI Features (mocking, integration tests, deterministic testing)
10. Package Reference
