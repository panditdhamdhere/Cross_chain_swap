import { Router } from 'express';

const router = Router();

// Get yield farming pools
router.get('/pools', (_req, res) => {
  res.json({
    pools: [
      {
        id: 'eth-usdc',
        name: 'ETH-USDC LP',
        apy: '12.5%',
        tvl: '$2.4M',
        tokens: ['ETH', 'USDC'],
        chain: 'Ethereum'
      },
      {
        id: 'near-eth',
        name: 'NEAR-ETH LP',
        apy: '18.2%',
        tvl: '$1.8M',
        tokens: ['NEAR', 'ETH'],
        chain: 'Cross-Chain'
      },
      {
        id: 'usdt-usdc',
        name: 'USDT-USDC LP',
        apy: '8.7%',
        tvl: '$5.2M',
        tokens: ['USDT', 'USDC'],
        chain: 'Ethereum'
      }
    ]
  });
});

// Stake tokens
router.post('/stake', (req, res) => {
  const { poolId, amount, userAddress } = req.body;
  
  res.json({
    success: true,
    txHash: '0x' + Math.random().toString(16).substr(2, 64),
    poolId,
    amount,
    userAddress,
    timestamp: new Date().toISOString()
  });
});

// Unstake tokens
router.post('/unstake', (req, res) => {
  const { poolId, amount, userAddress } = req.body;
  
  res.json({
    success: true,
    txHash: '0x' + Math.random().toString(16).substr(2, 64),
    poolId,
    amount,
    userAddress,
    timestamp: new Date().toISOString()
  });
});

// Claim rewards
router.post('/claim', (req, res) => {
  const { poolId, userAddress } = req.body;
  
  res.json({
    success: true,
    txHash: '0x' + Math.random().toString(16).substr(2, 64),
    poolId,
    userAddress,
    timestamp: new Date().toISOString()
  });
});

// Get user stakes
router.get('/user-stakes/:userAddress', (req, res) => {
  const { userAddress: _userAddress } = req.params;
  
  // Mock user stakes data
  res.json({
    stakes: [
      {
        poolId: 'eth-usdc',
        amount: '1.5',
        rewards: '0.025',
        timestamp: new Date().toISOString()
      },
      {
        poolId: 'near-eth',
        amount: '0.8',
        rewards: '0.15',
        timestamp: new Date().toISOString()
      }
    ]
  });
});

export default router; 