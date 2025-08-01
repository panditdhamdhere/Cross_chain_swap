import { Router } from 'express';

const router = Router();

// Get blockchain status
router.get('/status', (_req, res) => {
  res.json({
    ethereum: {
      status: 'connected',
      network: 'sepolia',
      blockNumber: 12345678,
      gasPrice: '20000000000'
    },
    near: {
      status: 'connected',
      network: 'testnet',
      blockNumber: 98765432,
      gasPrice: '100000000000000000000000'
    }
  });
});

// Get wallet balance
router.get('/balance/:chain/:address', (req, res) => {
  const { chain, address } = req.params;
  
  const mockBalances = {
    ethereum: {
      ETH: '2.45',
      USDC: '1250.00',
      USDT: '500.00'
    },
    near: {
      NEAR: '15.8',
      USDC: '800.00'
    }
  };
  
  res.json({
    chain,
    address,
    balances: mockBalances[chain as keyof typeof mockBalances] || {}
  });
});

// Get transaction status
router.get('/tx/:txHash', (req, res) => {
  const { txHash } = req.params;
  
  res.json({
    txHash,
    status: 'confirmed',
    blockNumber: 12345678,
    gasUsed: '21000',
    gasPrice: '20000000000',
    timestamp: new Date().toISOString()
  });
});

export default router; 