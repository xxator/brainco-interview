import { Request, Response, NextFunction } from 'express';
import { AppError, ErrorResponse } from '../types';

export class ApplicationError extends Error implements AppError {
  statusCode: number;
  isOperational: boolean;

  constructor(message: string, statusCode: number = 500, isOperational: boolean = true) {
    super(message);
    this.statusCode = statusCode;
    this.isOperational = isOperational;
    Object.setPrototypeOf(this, ApplicationError.prototype);
  }
}

export function errorHandler(
  err: Error,
  _req: Request,
  res: Response,
  _next: NextFunction,
): void {
  const statusCode = err instanceof ApplicationError ? err.statusCode : 500;
  const message = err instanceof ApplicationError ? err.message : 'Internal Server Error';

  const response: ErrorResponse = {
    error: err.name,
    message,
    statusCode,
  };

  res.status(statusCode).json(response);
}
