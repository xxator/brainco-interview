import express from 'express';
import { healthRouter } from './routes/health';
import { errorHandler } from './middleware/error-handler';

const app = express();

app.use(express.json());
app.use(healthRouter);
app.use(errorHandler);

export { app };
