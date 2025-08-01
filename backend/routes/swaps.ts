import { Router } from 'express';

const router = Router();

// Get available tokens
router.get('/tokens', (_req, res) => {
  res.json({
    tokens: [
      { symbol: 'ETH', name: 'Ethereum', chain: 'ethereum', address: '0x0000000000000000000000000000000000000000' },
      { symbol: 'USDC', name: 'USD Coin', chain: 'ethereum', address: '0xA0b86a33E6441b8C4C8C8C8C8C8C8C8C8C8C8C8' },
      { symbol: 'NEAR', name: 'NEAR Protocol', chain: 'near', address: 'near' },
      { symbol: 'USDT', name: 'Tether', chain: 'ethereum', address: '0xdAC17F958D2ee523a2206206994597C13D831ec7' }
    ]
  });
});

// Get quote for swap
router.post('/quote', (req, res) => {
  const { fromToken, toToken, amount } = req.body;
  
  // Mock quote response
  const mockQuote = {
    fromToken,
    toToken,
    fromAmount: amount,
    toAmount: (parseFloat(amount) * 0.95).toString(), // 5% slippage
    priceImpact: '0.5%',
    gasEstimate: '0.005 ETH',
    route: [
      { protocol: '1inch', name: '1inch Fusion+' },
      { protocol: 'cross-chain', name: 'NEAR Bridge' }
    ],
    validUntil: new Date(Date.now() + 300000).toISOString() // 5 minutes
  };
  
  res.json(mockQuote);
});

// Execute swap
router.post('/execute', (req, res) => {
  const { quote, userAddress } = req.body;
  
  // Mock swap response
  const mockSwap = {
    txHash: '0x' + Math.random().toString(16).substr(2, 64),
    status: 'pending',
    fromToken: quote.fromToken,
    toToken: quote.toToken,
    fromAmount: quote.fromAmount,
    toAmount: quote.toAmount,
    userAddress,
    timestamp: new Date().toISOString()
  };
  
  res.json(mockSwap);
});

// Get swap history
router.get('/history', (_req, res) => {
  res.json({
    swaps: [
      {
        id: '1',
        fromToken: 'ETH',
        toToken: 'USDC',
        fromAmount: '1.0',
        toAmount: '1800',
        status: 'completed',
        timestamp: new Date().toISOString()
      }
    ]
  });
});

export default router; 