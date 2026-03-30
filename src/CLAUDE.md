# src/

Application source code. Express.js + TypeScript.

## Files

| File | Purpose | Exports |
|------|---------|---------|
| `index.ts` | Entry point. Starts HTTP server on `config.port` | — |
| `app.ts` | Express app setup. Registers middleware and routes | `app` |

## Subdirectories

| Dir | Purpose |
|-----|---------|
| `config/` | Environment configuration (port, AWS, AI) |
| `routes/` | Express route handlers |
| `middleware/` | Express middleware (error handling, validation) |
| `services/` | Business logic, AWS wrappers, AI services |
| `types/` | Shared TypeScript interfaces |

## App Middleware Chain (order matters)
1. `express.json()` — body parsing
2. `healthRouter` — health check route
3. `errorHandler` — global error handler (must be last)

## Adding a New Route
1. Create file in `routes/` (e.g., `routes/users.ts`)
2. Export a named Router (e.g., `usersRouter`)
3. Register in `app.ts`: `app.use(usersRouter)` — before `errorHandler`
4. Update this CLAUDE.md
