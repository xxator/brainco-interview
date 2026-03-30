# src/config/

Centralized configuration from environment variables.

## Files

| File | Exports | Description |
|------|---------|-------------|
| `index.ts` | `config` | Single config object with all env vars |

## Config Shape

```typescript
config.port          // number — HTTP port (default: 3000)
config.nodeEnv       // string — 'development' | 'test' | 'production'
config.aws.region    // string — AWS region (default: 'us-east-1')
config.aws.endpoint  // string — LocalStack URL (default: 'http://localhost:4566')
config.aws.accessKeyId     // string — (default: 'test')
config.aws.secretAccessKey // string — (default: 'test')
config.ai.apiKey        // string — OpenAI API key (default: 'ollama')
config.ai.baseUrl       // string — OpenAI base URL (default: 'http://localhost:11434/v1')
config.ai.model         // string — Chat model (default: 'llama3.2')
config.ai.embeddingModel // string — Embedding model (default: 'nomic-embed-text')
config.ai.maxTokens     // number — Max tokens (default: 4096)
config.ai.chromaDbUrl   // string — ChromaDB URL (default: 'http://localhost:8000')
```

## Adding Config
1. Add env var to `.env.example` and `.env.test`
2. Add to the `config` object in `index.ts` with a sensible default
3. Update this CLAUDE.md
