import express, { Request, Response, NextFunction } from 'express';
import helmet from 'helmet';
import cors from 'cors';
import rateLimit from 'express-rate-limit';
import dotenv from 'dotenv';

dotenv.config();

const app = express();

// --- Security Middleware ---
app.use(helmet()); // Sets HTTP headers for security
app.use(cors()); // Enable CORS with default options
app.use(express.json());

// Rate limiting to prevent brute-force attacks
const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100 // limit each IP to 100 requests per window
});
app.use(limiter);

// --- Sample Routes ---
app.get('/', (req: Request, res: Response) => {
  res.send('BrokenCrystals backend running securely!');
});

// --- Error Handling ---
app.use((err: Error, req: Request, res: Response, next: NextFunction) => {
  console.error(err.stack);
  res.status(500).send({ message: 'Internal Server Error' });
});

export default app;
