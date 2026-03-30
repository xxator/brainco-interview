# src/routes/

Express route handlers. Each file exports a named Router.

## Files

| File | Exports | Routes | Description |
|------|---------|--------|-------------|
| `health.ts` | `healthRouter` | `GET /health` | Returns `{ status, timestamp, uptime }` |

## Conventions
- One router per domain/resource (e.g., `users.ts`, `documents.ts`)
- Export as named export: `export { router as xRouter }`
- Route handlers should be thin — call services for business logic
- Validate request body with Zod middleware (see `docs/ai-playbook.md` Section 8.1)
- Use types from `src/types/` for request/response shapes
- Register new routers in `src/app.ts` before the error handler

## Adding a Route
1. Create `src/routes/<name>.ts`
2. `const router = Router()` → define routes → `export { router as <name>Router }`
3. Register in `src/app.ts`: `app.use(<name>Router)`
4. Add integration test in `tests/integration/<name>.test.ts`
5. Update this CLAUDE.md
