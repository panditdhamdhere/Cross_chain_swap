import { Request, Response, NextFunction } from 'express';

export const authMiddleware = (req: Request, res: Response, next: NextFunction) => {
  const token = req.headers.authorization?.replace('Bearer ', '');
  
  if (!token) {
    return res.status(401).json({ error: 'No token provided' });
  }
  
  // Mock token verification
  // In production, you would verify the JWT token here
  try {
    // Mock user data
    (req as any).user = {
      id: '1',
      email: 'user@example.com',
      walletAddress: '0x1234567890123456789012345678901234567890'
    };
    return next();
  } catch (error) {
    return res.status(401).json({ error: 'Invalid token' });
  }
}; 