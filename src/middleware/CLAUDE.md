# src/middleware/

Express middleware functions.

## Files

| File | Exports | Description |
|------|---------|-------------|
| `error-handler.ts` | `ApplicationError`, `errorHandler` | Global error handling |

## ApplicationError Class
```typescript
new ApplicationError(message: string, statusCode?: number, isOperational?: boolean)
```
- Extends `Error`, implements `AppError` interface from `src/types/`
- Default statusCode: 500, default isOperational: true
- Throw in services/routes for automatic error response formatting

## errorHandler Middleware
- Must be registered LAST in `app.ts` (after all routes)
- Catches `ApplicationError` → returns `{ error, message, statusCode }` with correct HTTP status
- Catches unknown errors → returns 500 with "Internal Server Error"

## Adding Middleware
1. Create `src/middleware/<name>.ts`
2. Export the middleware function
3. Register in `src/app.ts` in the correct position (order matters)
4. Update this CLAUDE.md
