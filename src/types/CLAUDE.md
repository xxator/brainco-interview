# src/types/

Shared TypeScript interfaces for the application layer.

## Files

| File | Exports | Description |
|------|---------|-------------|
| `index.ts` | `AppError`, `HealthResponse`, `ErrorResponse` | Core application types |

## Interfaces

**AppError** — `{ statusCode: number, isOperational: boolean }` (extends Error)
- Used by `ApplicationError` class in `src/middleware/error-handler.ts`

**HealthResponse** — `{ status: 'ok' | 'error', timestamp: string, uptime: number }`
- Returned by `GET /health`

**ErrorResponse** — `{ error: string, message: string, statusCode: number }`
- Returned by error handler middleware

## Conventions
- This directory is for **application-level** types (request/response shapes, domain models)
- AI-specific types live in `src/services/ai/types.ts`
- Keep interfaces minimal — add properties as needed, don't speculate

## Adding Types
1. Add interface/type to `index.ts` (or create a new file for a new domain)
2. Export from `index.ts`
3. Update this CLAUDE.md
