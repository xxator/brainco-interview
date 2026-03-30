export interface AppError extends Error {
  statusCode: number;
  isOperational: boolean;
}

export interface HealthResponse {
  status: 'ok' | 'error';
  timestamp: string;
  uptime: number;
}

export interface ErrorResponse {
  error: string;
  message: string;
  statusCode: number;
}
