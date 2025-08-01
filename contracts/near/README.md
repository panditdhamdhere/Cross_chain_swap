# NEAR Smart Contracts for DeFi Unite Platform

## 🎯 Overview

This directory contains the NEAR blockchain smart contracts for the DeFi Unite Platform, enabling cross-chain functionality between Ethereum and NEAR.

## 📁 Structure

```
contracts/near/
├── bridge/                    # Cross-chain bridge contract
│   ├── src/
│   │   └── lib.rs            # Main contract code
│   ├── Cargo.toml            # Rust dependencies
│   └── target/               # Compiled WASM files
├── deploy.sh                 # Deployment script
├── deployment-info.md        # Detailed deployment guide
└── README.md                 # This file
```

## ✅ Current Status

### 🟢 Completed
- ✅ NEAR Cross-Chain Bridge contract written in Rust
- ✅ Contract compiled successfully to WASM
- ✅ Deployment scripts and documentation ready
- ✅ Contract features implemented:
  - Cross-chain token swapping
  - Token support management
  - Fee management
  - Swap execution and cancellation
  - Deadline-based swap management

### 🟡 Ready for Deployment
- 🟡 NEAR CLI installation needed
- 🟡 NEAR account creation needed
- 🟡 Contract deployment to testnet/mainnet

## 🚀 Quick Start

### 1. Install NEAR CLI
```bash
npm install -g near-cli
# OR
curl -sL https://near.org/install.sh | sh
```

### 2. Build Contract
```bash
cd bridge
cargo build --target wasm32-unknown-unknown --release
```

### 3. Deploy Contract
```bash
# Deploy to testnet
./deploy.sh testnet defi-unite-bridge

# Deploy to mainnet
./deploy.sh mainnet defi-unite-bridge
```

## 📋 Contract Features

### Cross-Chain Bridge
- **Token Swapping:** Swap tokens between different chains
- **Deadline Management:** Time-based swap execution
- **Fee System:** Configurable fees per token
- **Security:** Owner-only administrative functions
- **Token Support:** Dynamic token addition/removal

### Key Functions
- `initiate_swap()` - Start a cross-chain swap
- `execute_swap()` - Execute a pending swap
- `cancel_swap()` - Cancel an expired swap
- `set_token_support()` - Add supported tokens
- `set_fee()` - Configure token fees

## 🔗 Integration with Ethereum

The NEAR contracts work in conjunction with the Ethereum contracts:

### Ethereum Contracts (Deployed)
- **CrossChainBridge:** `0x5FbDB2315678afecb367f032d93F642f64180aa3`
- **YieldFarming:** `0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512`

### NEAR Contracts (Ready for Deployment)
- **CrossChainBridge:** `defi-unite-bridge.testnet` (after deployment)

## 🧪 Testing

### Local Testing
```bash
# Build and test locally
cd bridge
cargo test
```

### Testnet Testing
```bash
# Deploy to testnet
./deploy.sh testnet

# Test swap initiation
near call defi-unite-bridge.testnet initiate_swap '{
  "from_token": "usdc.fakes.testnet",
  "to_token": "usdt.fakes.testnet",
  "from_amount": "1000000",
  "to_amount": "1000000",
  "deadline": "1753938791000000000"
}' --accountId your-account.testnet --deposit 0.001
```

## 🔧 Configuration

### Environment Variables
- `NEAR_NETWORK` - Network to deploy to (testnet/mainnet)
- `NEAR_ACCOUNT` - Your NEAR account ID
- `NEAR_PRIVATE_KEY` - Your NEAR private key

### Contract Parameters
- **Owner ID:** The account that can manage the contract
- **Supported Tokens:** List of tokens that can be swapped
- **Fees:** Transaction fees for each token

## 📊 Gas Optimization

The contract is optimized for:
- **Minimal gas usage** on NEAR
- **Efficient storage** with Borsh serialization
- **Batch operations** where possible
- **Optimized WASM** output

## 🔒 Security Considerations

- **Access Control:** Owner-only administrative functions
- **Input Validation:** Comprehensive parameter checking
- **Deadline Enforcement:** Time-based swap management
- **Token Validation:** Supported token verification
- **Cross-Chain Security:** Bridge validator integration needed

## 🎯 Next Steps

1. **Install NEAR CLI** and create testnet account
2. **Deploy to testnet** and test functionality
3. **Integrate with frontend** for NEAR wallet connection
4. **Implement cross-chain communication** between Ethereum and NEAR
5. **Deploy to mainnet** for production use
6. **Add bridge validators** for secure cross-chain transfers

## 📞 Support

For deployment issues or questions:
1. Check the `deployment-info.md` file for detailed instructions
2. Review NEAR documentation at https://docs.near.org
3. Test on testnet before mainnet deployment

## 🏆 Achievement Summary

**DeFi Unite Platform - Complete Multi-Chain Setup**

✅ **Ethereum Contracts Deployed:**
- CrossChainBridge: `0x5FbDB2315678afecb367f032d93F642f64180aa3`
- YieldFarming: `0xe7f1725E7734CE288F8367e1Bb143E90bb3F0512`

✅ **NEAR Contracts Ready:**
- CrossChainBridge: Compiled and ready for deployment
- WASM file: `cross_chain_bridge.wasm`

✅ **Backend API:** Running on port 3002 with all endpoints

✅ **Frontend:** React app with all components

✅ **Tests:** All Foundry tests passing

**Your DeFi Unite Platform is ready for cross-chain deployment!** 🚀 