import OpenAI from 'openai';
import { config } from '../../config';

export function createOpenAIClient(overrides?: {
  apiKey?: string;
  baseURL?: string;
}): OpenAI {
  return new OpenAI({
    apiKey: overrides?.apiKey ?? config.ai.apiKey,
    baseURL: overrides?.baseURL ?? config.ai.baseUrl,
  });
}
