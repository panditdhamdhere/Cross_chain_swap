import { Router } from 'express';
import { AuthService } from '../services/auth';

const router = Router();
const authService = new AuthService();

// Register user
router.post('/register', async (req, res) => {
  try {
    const { email, password, walletAddress } = req.body;
    const user = await authService.registerUser(email, password, walletAddress);
    res.json({ success: true, user });
  } catch (error) {
    res.status(400).json({ error: 'Registration failed' });
  }
});

// Login user
router.post('/login', async (req, res) => {
  try {
    const { email, password } = req.body;
    const token = await authService.loginUser(email, password);
    res.json({ success: true, token });
  } catch (error) {
    res.status(401).json({ error: 'Invalid credentials' });
  }
});

// Verify wallet signature
router.post('/verify-wallet', async (req, res) => {
  try {
    const { walletAddress, signature, message } = req.body;
    const isValid = await authService.verifyWalletSignature(walletAddress, signature, message);
    res.json({ success: true, isValid });
  } catch (error) {
    res.status(400).json({ error: 'Verification failed' });
  }
});

export default router; 