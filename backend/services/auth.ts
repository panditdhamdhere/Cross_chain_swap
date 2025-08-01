import bcrypt from 'bcryptjs';
import jwt from 'jsonwebtoken';

export class AuthService {
  private users: Map<string, any> = new Map();

  async registerUser(email: string, password: string, walletAddress: string) {
    const hashedPassword = await bcrypt.hash(password, 10);
    
    const user = {
      id: Date.now().toString(),
      email,
      password: hashedPassword,
      walletAddress,
      createdAt: new Date().toISOString()
    };
    
    this.users.set(email, user);
    return { id: user.id, email: user.email, walletAddress: user.walletAddress };
  }

  async loginUser(email: string, password: string) {
    const user = this.users.get(email);
    
    if (!user) {
      throw new Error('User not found');
    }
    
    const isValidPassword = await bcrypt.compare(password, user.password);
    
    if (!isValidPassword) {
      throw new Error('Invalid password');
    }
    
    const token = jwt.sign(
      { userId: user.id, email: user.email },
      process.env['JWT_SECRET'] || 'secret',
      { expiresIn: '24h' }
    );
    
    return token;
  }

  async verifyWalletSignature(_walletAddress: string, _signature: string, _message: string) {
    // Mock wallet signature verification
    // In production, you would verify the signature using ethers.js or similar
    return true;
  }
} 