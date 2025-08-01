# API Documentation

## Base URL
```
http://localhost:3001/api
```

## Authentication

Most endpoints require authentication via JWT token in the Authorization header:
```
Authorization: Bearer <your-jwt-token>
```

## Endpoints

### Authentication

#### POST /auth/register
Register a new user account.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securepassword",
  "walletAddress": "0x1234567890123456789012345678901234567890"
}
```

**Response:**
```json
{
  "success": true,
  "user": {
    "id": "1",
    "email": "user@example.com",
    "walletAddress": "0x1234567890123456789012345678901234567890"
  }
}
```

#### POST /auth/login
Login with email and password.

**Request Body:**
```json
{
  "email": "user@example.com",
  "password": "securepassword"
}
```

**Response:**
```json
{
  "success": true,
  "token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
}
```

### Swaps

#### GET /swaps/tokens
Get list of supported tokens.

**Response:**
```json
{
  "tokens": [
    {
      "symbol": "ETH",
      "name": "Ethereum",
      "chain": "ethereum",
      "address": "0x0000000000000000000000000000000000000000"
    }
  ]
}
```

#### POST /swaps/quote
Get a quote for a swap.

**Request Body:**
```json
{
  "fromToken": {
    "symbol": "ETH",
    "chain": "ethereum"
  },
  "toToken": {
    "symbol": "USDC",
    "chain": "ethereum"
  },
  "amount": "1.0"
}
```

**Response:**
```json
{
  "fromToken": {...},
  "toToken": {...},
  "fromAmount": "1.0",
  "toAmount": "1800.0",
  "priceImpact": "0.5%",
  "gasEstimate": "0.005 ETH",
  "route": [
    {
      "protocol": "1inch",
      "name": "1inch Fusion+"
    }
  ],
  "validUntil": "2024-01-01T12:00:00.000Z"
}
```

#### POST /swaps/execute
Execute a swap transaction.

**Request Body:**
```json
{
  "quote": {...},
  "userAddress": "0x1234567890123456789012345678901234567890"
}
```

**Response:**
```json
{
  "txHash": "0x1234567890abcdef...",
  "status": "pending",
  "fromToken": "ETH",
  "toToken": "USDC",
  "fromAmount": "1.0",
  "toAmount": "1800.0",
  "userAddress": "0x1234567890123456789012345678901234567890",
  "timestamp": "2024-01-01T12:00:00.000Z"
}
```

### Yield Farming

#### GET /yield/pools
Get available yield farming pools.

**Response:**
```json
{
  "pools": [
    {
      "id": "eth-usdc",
      "name": "ETH-USDC LP",
      "apy": "12.5%",
      "tvl": "$2.4M",
      "tokens": ["ETH", "USDC"],
      "chain": "Ethereum"
    }
  ]
}
```

#### POST /yield/stake
Stake tokens in a yield farming pool.

**Request Body:**
```json
{
  "poolId": "eth-usdc",
  "amount": "1.0",
  "userAddress": "0x1234567890123456789012345678901234567890"
}
```

### NFT Marketplace

#### GET /nft/collections
Get NFT collections.

**Response:**
```json
{
  "collections": [
    {
      "id": "defi-unite",
      "name": "DeFi Unite",
      "description": "Cross-chain DeFi NFTs",
      "chain": "Ethereum",
      "floorPrice": "0.5 ETH",
      "totalSupply": 1000
    }
  ]
}
```

#### POST /nft/buy
Buy an NFT.

**Request Body:**
```json
{
  "nftId": "1",
  "price": "0.5 ETH",
  "userAddress": "0x1234567890123456789012345678901234567890"
}
```

### Blockchain

#### GET /blockchain/status
Get blockchain network status.

**Response:**
```json
{
  "ethereum": {
    "status": "connected",
    "network": "sepolia",
    "blockNumber": 12345678,
    "gasPrice": "20000000000"
  },
  "near": {
    "status": "connected",
    "network": "testnet",
    "blockNumber": 98765432,
    "gasPrice": "100000000000000000000000"
  }
}
```

#### GET /blockchain/balance/:chain/:address
Get wallet balance for a specific chain.

**Response:**
```json
{
  "chain": "ethereum",
  "address": "0x1234567890123456789012345678901234567890",
  "balances": {
    "ETH": "2.45",
    "USDC": "1250.00"
  }
}
```

## Error Responses

All endpoints return consistent error responses:

```json
{
  "error": "Error message",
  "timestamp": "2024-01-01T12:00:00.000Z",
  "path": "/api/swaps/quote"
}
```

## Rate Limiting

API requests are limited to 100 requests per 15-minute window per IP address.

## WebSocket Events

Real-time updates are available via WebSocket connection:

- `swap_update` - Swap status updates
- `pool_update` - Yield farming pool updates
- `price_update` - Token price updates 