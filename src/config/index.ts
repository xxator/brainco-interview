import dotenv from 'dotenv';

dotenv.config();

export const config = {
  port: parseInt(process.env.PORT || '3000', 10),
  nodeEnv: process.env.NODE_ENV || 'development',
  aws: {
    region: process.env.AWS_REGION || 'us-east-1',
    endpoint: process.env.AWS_ENDPOINT || 'http://localhost:4566',
    accessKeyId: process.env.AWS_ACCESS_KEY_ID || 'test',
    secretAccessKey: process.env.AWS_SECRET_ACCESS_KEY || 'test',
  },
  ai: {
    apiKey: process.env.OPENAI_API_KEY || 'ollama',
    baseUrl: process.env.OPENAI_BASE_URL || 'http://localhost:11434/v1',
    model: process.env.AI_MODEL || 'llama3.2',
    embeddingModel: process.env.EMBEDDING_MODEL || 'nomic-embed-text',
    maxTokens: parseInt(process.env.AI_MAX_TOKENS || '4096', 10),
    chromaDbUrl: process.env.CHROMADB_URL || 'http://localhost:8000',
  },
};
