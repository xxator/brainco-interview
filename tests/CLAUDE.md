# tests/

Jest test suite. Uses ts-jest for TypeScript, supertest for HTTP assertions.

## Structure

| Dir/File | Purpose |
|----------|---------|
| `setup.ts` | Jest setupFilesAfterEnv — sets test env vars (NODE_ENV, AWS, AI) |
| `unit/` | Unit tests — no external dependencies, mock everything |
| `integration/` | Integration tests — hit real LocalStack, ChromaDB, Ollama |
| `e2e/` | End-to-end tests — full HTTP request lifecycle via supertest |

## Existing Tests

| File | Tests |
|------|-------|
| `integration/health.test.ts` | `GET /health` returns 200 with status, timestamp, uptime |

## Conventions
- Test file naming: `<module>.test.ts`
- Follow AAA pattern: Arrange, Act, Assert
- Each test tests ONE thing
- Unit tests: mock external deps (OpenAI SDK, DynamoDB, ChromaDB)
- Integration tests: use real services (LocalStack on :4566, ChromaDB on :8000)
- Clean up resources in `afterAll` / `afterEach`

## Running Tests
```bash
npm test                  # All tests
npm run test:unit         # Unit only
npm run test:integration  # Integration only (needs LocalStack/ChromaDB)
npm run test:e2e          # E2E only
npm run test:watch        # Watch mode
npm run test:coverage     # Coverage report
```

## Adding Tests
1. Create test file in the appropriate directory (unit/integration/e2e)
2. For integration tests: ensure the required service is running (`just up`, `just chroma-up`)
3. Update this CLAUDE.md with the new test file and what it tests
