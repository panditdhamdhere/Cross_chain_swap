# 🚀 DeFi Unite Platform

A comprehensive cross-chain DeFi platform built with React, Node.js, Ethereum, and NEAR blockchain technologies.

## 🌟 Features

### 🔄 Cross-Chain Swapping
- Swap tokens between Ethereum and NEAR
- Real-time price feeds and quotes
- Secure cross-chain bridge functionality
- Support for multiple token pairs

### 🌾 Yield Farming
- Liquidity pool staking
- Automated reward distribution
- APY tracking and optimization
- Multi-chain yield strategies

### 🎨 NFT Marketplace
- Cross-chain NFT trading
- Collection management
- Auction and bidding system
- Creator royalties

### 📊 Dashboard & Analytics
- Portfolio tracking across chains
- Transaction history
- Performance analytics
- Real-time market data

## 🏗️ Architecture

```
DeFi Unite Platform/
├── frontend/                 # React TypeScript frontend
├── backend/                  # Node.js Express API
├── contracts/
│   ├── ethereum/            # Solidity smart contracts
│   └── near/               # Rust NEAR contracts
└── docs/                   # Documentation
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- Rust (for NEAR contracts)
- Foundry (for Ethereum contracts)
- NEAR CLI (for NEAR deployment)

### 1. Clone the Repository
```bash
git clone https://github.com/panditdhamdhere/Cross_chain_swap
cd defi-unite-platform
```

### 2. Install Dependencies
```bash
# Install frontend dependencies
cd frontend
npm install

# Install backend dependencies
cd ../backend
npm install

# Install Ethereum contract dependencies
cd ../contracts/ethereum
forge install

# Install NEAR contract dependencies
cd ../contracts/near/bridge
cargo build --target wasm32-unknown-unknown --release
```

### 3. Environment Setup
```bash
# Copy environment files
cp .env.example .env
cp frontend/.env.example frontend/.env
cp backend/.env.example backend/.env
```

### 4. Start Development Servers
```bash
# Start backend (Terminal 1)
npm run dev:backend

# Start frontend (Terminal 2)
cd frontend
npm start

# Start local Ethereum node (Terminal 3)
cd contracts/ethereum
anvil
```

### 5. Deploy Smart Contracts
```bash
# Deploy Ethereum contracts
cd contracts/ethereum
forge script script/Deploy.s.sol:DeployScript --rpc-url http://localhost:8545 --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast

# Deploy NEAR contracts (after installing NEAR CLI)
cd ../near
./deploy.sh testnet defi-unite-bridge
```

## 📋 Smart Contracts

### Ethereum Contracts
- **CrossChainBridge:** `0x5FbDB2315678afecb367f032d93F642f64180aa3`
- **YieldFarming:** `0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512`

### NEAR Contracts
- **CrossChainBridge:** Ready for deployment to testnet/mainnet

## 🔧 Configuration

### Frontend Configuration
```typescript
// frontend/src/config/contracts.ts
export const CONTRACTS = {
  ethereum: {
    crossChainBridge: "0x5FbDB2315678afecb367f032d93F642f64180aa3",
    yieldFarming: "0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512"
  },
  near: {
    crossChainBridge: "defi-unite-bridge.testnet" // After deployment
  }
};
```

### Backend Configuration
```typescript
// backend/config/blockchain.ts
export const BLOCKCHAIN_CONFIG = {
  ethereum: {
    rpcUrl: process.env.ETHEREUM_RPC_URL || "http://localhost:8545",
    chainId: 31337 // Local Anvil
  },
  near: {
    networkId: process.env.NEAR_NETWORK || "testnet",
    nodeUrl: process.env.NEAR_NODE_URL || "https://rpc.testnet.near.org"
  }
};
```

## 🧪 Testing

### Frontend Tests
```bash
cd frontend
npm test
```

### Backend Tests
```bash
cd backend
npm test
```

### Smart Contract Tests
```bash
# Ethereum contracts
cd contracts/ethereum
forge test

# NEAR contracts
cd contracts/near/bridge
cargo test
```

## 📚 API Documentation

### Backend Endpoints

#### Swaps
- `GET /api/tokens` - Get supported tokens
- `POST /api/quote` - Get swap quote
- `POST /api/execute` - Execute swap

#### Yield Farming
- `GET /api/yield/pools` - Get farming pools
- `POST /api/yield/stake` - Stake tokens
- `POST /api/yield/unstake` - Unstake tokens
- `POST /api/yield/claim` - Claim rewards

#### NFTs
- `GET /api/nft/collection` - Get NFT collection
- `POST /api/nft/purchase` - Purchase NFT

#### Dashboard
- `GET /api/dashboard/stats` - Get platform stats
- `GET /api/dashboard/transactions/:userAddress` - Get user transactions
- `GET /api/dashboard/portfolio/:userAddress` - Get user portfolio

## 🔒 Security

### Smart Contract Security
- OpenZeppelin contracts for Ethereum
- NEAR SDK security best practices
- Comprehensive test coverage
- Access control and validation

### Frontend Security
- MetaMask integration
- NEAR Wallet integration
- Input validation
- Secure API communication

### Backend Security
- JWT authentication
- Rate limiting
- Input sanitization
- CORS configuration

## 🚀 Deployment

### Frontend Deployment
```bash
cd frontend
npm run build
# Deploy build/ folder to your hosting service
```

### Backend Deployment
```bash
cd backend
npm run build
npm start
# Deploy to your server or cloud platform
```

### Smart Contract Deployment
```bash
# Ethereum (Mainnet)
cd contracts/ethereum
forge script script/Deploy.s.sol:DeployScript --rpc-url $MAINNET_RPC_URL --private-key $PRIVATE_KEY --broadcast

# NEAR (Mainnet)
cd contracts/near
./deploy.sh mainnet defi-unite-bridge
```

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

### Development Guidelines
- Follow TypeScript best practices
- Write comprehensive tests
- Update documentation
- Follow conventional commits

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- [OpenZeppelin](https://openzeppelin.com/) for secure smart contracts
- [NEAR Protocol](https://near.org/) for blockchain infrastructure
- [React](https://reactjs.org/) for frontend framework
- [Express.js](https://expressjs.com/) for backend framework
- [Foundry](https://getfoundry.sh/) for Ethereum development

## 📞 Support

- **Documentation:** [docs/](docs/)
- **Issues:** [GitHub Issues](https://github.com/yourusername/defi-unite-platform/issues)
- **Discussions:** [GitHub Discussions](https://github.com/yourusername/defi-unite-platform/discussions)

## 🏆 Project Status

**✅ Complete Multi-Chain DeFi Platform**

- ✅ Cross-chain swapping between Ethereum and NEAR
- ✅ Yield farming with automated rewards
- ✅ NFT marketplace with cross-chain support
- ✅ Real-time dashboard and analytics
- ✅ Comprehensive test coverage
- ✅ Production-ready smart contracts
- ✅ Modern React frontend
- ✅ Scalable Node.js backend

**Ready for production deployment! 🚀** 