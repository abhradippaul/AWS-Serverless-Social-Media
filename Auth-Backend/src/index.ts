import dotenv from 'dotenv';
if (!process.env.AWS_LAMBDA_FUNCTION_NAME) {
    dotenv.config();
}

import express, { type Request, type Response } from 'express';
import cors from 'cors';
import serverless from 'serverless-http';

const app = express();
const PORT = process.env.PORT || 5000;

// Middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Informational routes
app.get(['/', '/home'], (_req: Request, res: Response) => {
    res.status(200).json({
        name: 'Serverless File Storage API',
        message: 'Welcome to the Serverless File Storage API',
        status: 'running',
        endpoints: {
            home: '/',
            health: '/health',
            s3Config: '/api/config',
            getUploadUrl: 'POST /api/files/upload-url',
            getDownloadUrl: 'POST /api/files/download-url',
            deleteFile: 'DELETE /api/files',
        },
    });
});

app.get('/health', (_req: Request, res: Response) => {
    res.status(200).json({
        status: 'healthy',
        uptime: `${Math.floor(process.uptime())}s`,
        timestamp: new Date().toISOString(),
    });
});

// 404 Handler
app.use((_req: Request, res: Response) => {
    res.status(404).json({ error: 'Route not found' });
});

// Export handler for AWS Lambda
export const handler = serverless(app);

// Start server locally when not running in AWS Lambda
if (!process.env.AWS_LAMBDA_FUNCTION_NAME) {
    app.listen(PORT, () => {
        console.log(`Server is running on http://localhost:${PORT}`);
    });
}