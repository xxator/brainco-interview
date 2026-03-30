import { Router, Request, Response } from 'express';
import { HealthResponse } from '../types';

const router = Router();

router.get('/health', (_req: Request, res: Response) => {
  const response: HealthResponse = {
    status: 'ok',
    timestamp: new Date().toISOString(),
    uptime: process.uptime(),
  };
  res.json(response);
});

export { router as healthRouter };
