import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';

// Import routes
import authRoutes from './routes/auth';
import swapRoutes from './routes/swaps';
import yieldRoutes from './routes/yield';
import nftRoutes from './routes/nft';
import blockchainRoutes from './routes/blockchain';
import dashboardRoutes from './routes/dashboard';

// Import middleware
import { errorHandler } from './middleware/errorHandler';
import { rateLimiter } from './middleware/rateLimiter';
import { authMiddleware } from './middleware/auth';

// Import services
import { DatabaseService } from './services/database';
import { BlockchainService } from './services/blockchain';
import { SwapService } from './services/swap';
import { YieldService } from './services/yield';
import { NFTService } from './services/nft';

// Load environment variables
dotenv.config();

const app = express();
const PORT = process.env['PORT'] || 3001;

// Initialize services
const databaseService = new DatabaseService();
const blockchainService = new BlockchainService();
const swapService = new SwapService(blockchainService);
const yieldService = new YieldService(blockchainService);
const nftService = new NFTService(blockchainService);

// Middleware
app.use(cors({
  origin: process.env['FRONTEND_URL'] || "http://localhost:3000",
  credentials: true
}));
app.use(express.json());
app.use(rateLimiter);

// Health check
app.get('/health', (_req, res) => {
  res.json({
    status: 'OK',
    timestamp: new Date().toISOString(),
    version: '1.0.0'
  });
});

// API Routes
app.use('/api/auth', authRoutes);
app.use('/api', swapRoutes); // No auth middleware for swap routes
app.use('/api/yield', authMiddleware, yieldRoutes);
app.use('/api/nft', authMiddleware, nftRoutes);
app.use('/api/blockchain', blockchainRoutes);
app.use('/api/dashboard', dashboardRoutes);

// Error handling
app.use(errorHandler);

// 404 handler
app.use('*', (req, res) => {
  res.status(404).json({
    error: 'Route not found',
    path: req.originalUrl
  });
});

// Start server
async function startServer() {
  try {
    // Initialize database
    await databaseService.connect();
    console.log('✅ Database connected');

    // Initialize blockchain services
    await blockchainService.initialize();
    console.log('✅ Blockchain services initialized');

    // Start background services
    swapService.startBackgroundTasks();
    yieldService.startBackgroundTasks();
    nftService.startBackgroundTasks();

    app.listen(PORT, () => {
      console.log(`🚀 Backend server running on port ${PORT}`);
      console.log(`📊 Health check: http://localhost:${PORT}/health`);
      console.log(`🔗 API base: http://localhost:${PORT}/api`);
    });
  } catch (error) {
    console.error('❌ Failed to start server:', error);
    process.exit(1);
  }
}

// Graceful shutdown
process.on('SIGTERM', async () => {
  console.log('🛑 Shutting down gracefully...');
  await databaseService.disconnect();
  process.exit(0);
});

startServer(); 