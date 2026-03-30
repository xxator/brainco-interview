import type { ChatCompletionMessageParam } from 'openai/resources/chat/completions';

export interface AIServiceConfig {
  apiKey: string;
  baseUrl: string;
  model: string;
  embeddingModel: string;
  maxTokens: number;
  chromaDbUrl: string;
}

export interface ChatMessage {
  role: 'system' | 'user' | 'assistant' | 'tool';
  content: string;
  toolCallId?: string;
}

export interface ToolDefinition {
  name: string;
  description: string;
  parameters: Record<string, unknown>;
}

export type ToolHandler = (args: Record<string, unknown>) => Promise<string>;

export interface EmbeddingResult {
  embedding: number[];
  text: string;
  index: number;
}

export interface RetrievalResult {
  id: string;
  document: string;
  score: number;
  metadata?: Record<string, string>;
}

export interface StreamEvent {
  type: 'content' | 'tool_call' | 'tool_result' | 'error' | 'done';
  content?: string;
  toolName?: string;
  toolArgs?: Record<string, unknown>;
  error?: string;
}

export interface EmbeddingService {
  embed(text: string): Promise<number[]>;
  embedBatch(texts: string[]): Promise<number[][]>;
}

export interface VectorStoreService {
  addDocuments(
    collectionName: string,
    documents: string[],
    embeddings: number[][],
    ids: string[],
    metadatas?: Record<string, string>[],
  ): Promise<void>;

  query(
    collectionName: string,
    queryEmbedding: number[],
    nResults?: number,
    whereFilter?: Record<string, string>,
  ): Promise<RetrievalResult[]>;

  deleteCollection(collectionName: string): Promise<void>;
}

export { ChatCompletionMessageParam };
