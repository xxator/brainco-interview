# src/services/

Business logic and external service wrappers. Route handlers call services — not the other way around.

## Subdirectories

| Dir | Purpose |
|-----|---------|
| `ai/` | AI/ML services (OpenAI client, embeddings, vector store) |

## Conventions
- Services receive dependencies via factory functions or constructor (dependency injection)
- Never import `config` directly in a service — receive it as a parameter
- Services are stateless — no module-level mutable state
- Each service file should have a corresponding test in `tests/unit/`
- Use `ApplicationError` from `src/middleware/error-handler.ts` for business errors

## Adding a Service
1. Create `src/services/<name>.ts` (or `src/services/<domain>/`)
2. Export factory function or class that accepts dependencies
3. Add unit tests in `tests/unit/<name>.test.ts`
4. Add integration tests in `tests/integration/` if it touches external services
5. Update this CLAUDE.md
