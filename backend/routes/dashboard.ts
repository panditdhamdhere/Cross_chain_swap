import { Router } from 'express';

const router = Router();

// Get dashboard stats
router.get('/stats', (_req, res) => {
  res.json({
    stats: [
      {
        name: 'Total Value Locked',
        value: '$12.4M',
        change: '+12.5%',
        changeType: 'positive'
      },
      {
        name: '24h Volume',
        value: '$2.8M',
        change: '+8.2%',
        changeType: 'positive'
      },
      {
        name: 'Active Users',
        value: '1,247',
        change: '+15.3%',
        changeType: 'positive'
      },
      {
        name: 'Total Swaps',
        value: '8,932',
        change: '+22.1%',
        changeType: 'positive'
      }
    ]
  });
});

// Get user transactions
router.get('/transactions/:userAddress', (req, res) => {
  const { userAddress: _userAddress } = req.params;
  
  res.json({
    transactions: [
      {
        id: '1',
        type: 'swap',
        from: 'ETH',
        to: 'USDC',
        amount: '2.5 ETH',
        status: 'completed',
        timestamp: '2 minutes ago',
        txHash: '0x1234...5678',
        chain: 'Ethereum'
      },
      {
        id: '2',
        type: 'stake',
        pool: 'ETH-USDC LP',
        amount: '1.0 ETH',
        status: 'pending',
        timestamp: '5 minutes ago',
        txHash: '0xabcd...efgh',
        chain: 'Ethereum'
      },
      {
        id: '3',
        type: 'nft-purchase',
        nft: 'DeFi Unite #001',
        amount: '0.5 ETH',
        status: 'completed',
        timestamp: '1 hour ago',
        txHash: '0x5678...9abc',
        chain: 'Ethereum'
      }
    ]
  });
});

// Get user portfolio
router.get('/portfolio/:userAddress', (req, res) => {
  const { userAddress: _userAddress } = req.params;
  
  res.json({
    assets: [
      {
        symbol: 'ETH',
        amount: '2.45',
        value: '$4,410',
        change24h: '+5.2%',
        chain: 'Ethereum'
      },
      {
        symbol: 'USDC',
        amount: '1,250.00',
        value: '$1,250',
        change24h: '0.0%',
        chain: 'Ethereum'
      },
      {
        symbol: 'NEAR',
        amount: '15.8',
        value: '$39.50',
        change24h: '+12.3%',
        chain: 'NEAR'
      }
    ],
    totalValue: '$5,779.50',
    change24h: '+6.8%'
  });
});

export default router; 