import { Router } from 'express';

const router = Router();

// Get NFT collections
router.get('/collections', (_req, res) => {
  res.json({
    collections: [
      {
        id: 'defi-unite',
        name: 'DeFi Unite',
        description: 'Cross-chain DeFi NFTs',
        chain: 'Ethereum',
        floorPrice: '0.5 ETH',
        totalSupply: 1000
      },
      {
        id: 'bridge-collection',
        name: 'Bridge Collection',
        description: 'NEAR Bridge NFTs',
        chain: 'NEAR',
        floorPrice: '2.1 NEAR',
        totalSupply: 500
      }
    ]
  });
});

// Get NFTs in collection
router.get('/collections/:collectionId/nfts', (req, res) => {
  const { collectionId: _collectionId } = req.params;
  
  res.json({
    nfts: [
      {
        id: '1',
        name: 'DeFi Unite #001',
        price: '0.5 ETH',
        image: 'https://via.placeholder.com/300x300/6366f1/ffffff?text=DeFi+Unite',
        collection: 'DeFi Unite',
        chain: 'Ethereum'
      },
      {
        id: '2',
        name: 'Cross-Chain Bridge #042',
        price: '2.1 NEAR',
        image: 'https://via.placeholder.com/300x300/8b5cf6/ffffff?text=Bridge+NFT',
        collection: 'Bridge Collection',
        chain: 'NEAR'
      }
    ]
  });
});

// Buy NFT
router.post('/buy', (req, res) => {
  const { nftId, userAddress, price } = req.body;
  
  res.json({
    success: true,
    txHash: '0x' + Math.random().toString(16).substr(2, 64),
    nftId,
    userAddress,
    price,
    timestamp: new Date().toISOString()
  });
});

// List NFT for sale
router.post('/list', (req, res) => {
  const { nftId, userAddress, price } = req.body;
  
  res.json({
    success: true,
    txHash: '0x' + Math.random().toString(16).substr(2, 64),
    nftId,
    userAddress,
    price,
    timestamp: new Date().toISOString()
  });
});

// Get NFT collection (for frontend compatibility)
router.get('/collection', (_req, res) => {
  res.json({
    nfts: [
      {
        id: '1',
        name: 'DeFi Unite #001',
        price: '0.5',
        image: 'https://via.placeholder.com/300x300/6366f1/ffffff?text=DeFi+Unite',
        collection: 'DeFi Unite',
        chain: 'Ethereum',
        description: 'The first NFT from the DeFi Unite collection',
        attributes: [
          { trait_type: 'Rarity', value: 'Legendary' },
          { trait_type: 'Background', value: 'Cosmic' }
        ],
        creator: '0x1234...5678',
        owner: '0xabcd...efgh',
        views: 1247
      },
      {
        id: '2',
        name: 'Cross-Chain Bridge #042',
        price: '2.1',
        image: 'https://via.placeholder.com/300x300/8b5cf6/ffffff?text=Bridge+NFT',
        collection: 'Bridge Collection',
        chain: 'NEAR',
        description: 'A unique NFT representing the bridge between protocols',
        attributes: [
          { trait_type: 'Rarity', value: 'Epic' },
          { trait_type: 'Background', value: 'Neon' }
        ],
        creator: '0x5678...9abc',
        owner: '0xdef0...1234',
        views: 892
      }
    ]
  });
});

// Purchase NFT (for frontend compatibility)
router.post('/purchase', (req, res) => {
  const { nftId, price, userAddress } = req.body;
  
  res.json({
    success: true,
    txHash: '0x' + Math.random().toString(16).substr(2, 64),
    nftId,
    userAddress,
    price,
    timestamp: new Date().toISOString()
  });
});

export default router; 