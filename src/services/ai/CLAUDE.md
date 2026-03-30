# src/services/ai/

AI/ML service layer. Uses OpenAI SDK pointed at Ollama for local development.

## Reference
Full implementation patterns: `docs/ai-playbook.md`

## Files

| File | Exports | Description |
|------|---------|-------------|
| `types.ts` | `AIServiceConfig`, `ChatMessage`, `ToolDefinition`, `ToolHandler`, `EmbeddingResult`, `RetrievalResult`, `StreamEvent`, `EmbeddingService`, `VectorStoreService`, `ChatCompletionMessageParam` | All AI-related TypeScript interfaces |
| `openai-client.ts` | `createOpenAIClient(overrides?)` | Factory → configured OpenAI client (defaults to Ollama at localhost:11434) |
| `embedding.ts` | re-exports `EmbeddingService` type | Interface only — implement during interview |
| `vector-store.ts` | re-exports `VectorStoreService` type | Interface only — implement during interview |
| `index.ts` | barrel re-exports all of the above | Single import point: `from '../services/ai'` |

## Key Interfaces

**EmbeddingService** — `embed(text) → number[]`, `embedBatch(texts) → number[][]`

**VectorStoreService** — `addDocuments(collection, docs, embeddings, ids)`, `query(collection, embedding, nResults?)`, `deleteCollection(name)`

**ToolHandler** — `(args: Record<string, unknown>) → Promise<string>`

## Usage
```typescript
import { createOpenAIClient, type ToolHandler } from '../services/ai';
const client = createOpenAIClient(); // uses config defaults (Ollama)
```

## Adding AI Services
1. Create implementation file (e.g., `chroma-vector-store.ts`)
2. Implement the relevant interface (`VectorStoreService`, `EmbeddingService`)
3. Export from `index.ts`
4. Add tests — unit tests with mocked OpenAI, integration tests with real ChromaDB
5. Update this CLAUDE.md
