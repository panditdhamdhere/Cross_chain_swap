#!/bin/bash

# NEAR Contract Deployment Script
# Usage: ./deploy.sh [testnet|mainnet] [account-name]

set -e

NETWORK=${1:-testnet}
ACCOUNT_NAME=${2:-defi-unite-bridge}

echo "🚀 Deploying NEAR Cross-Chain Bridge Contract"
echo "Network: $NETWORK"
echo "Account: $ACCOUNT_NAME.$NETWORK"

# Build the contract
echo "📦 Building contract..."
cd bridge
cargo build --target wasm32-unknown-unknown --release
cd ..

# Check if WASM file exists
WASM_FILE="bridge/target/wasm32-unknown-unknown/release/cross_chain_bridge.wasm"
if [ ! -f "$WASM_FILE" ]; then
    echo "❌ WASM file not found: $WASM_FILE"
    exit 1
fi

echo "✅ Contract built successfully"

# Deploy to NEAR
echo "🌐 Deploying to NEAR $NETWORK..."

if [ "$NETWORK" = "mainnet" ]; then
    near deploy --accountId $ACCOUNT_NAME.near --wasmFile $WASM_FILE --networkId mainnet
    echo "🎉 Contract deployed to mainnet: $ACCOUNT_NAME.near"
else
    near deploy --accountId $ACCOUNT_NAME.testnet --wasmFile $WASM_FILE
    echo "🎉 Contract deployed to testnet: $ACCOUNT_NAME.testnet"
fi

echo ""
echo "📋 Next steps:"
echo "1. Initialize the contract with:"
if [ "$NETWORK" = "mainnet" ]; then
    echo "   near call $ACCOUNT_NAME.near new '{\"owner_id\": \"your-account.near\"}' --accountId your-account.near --networkId mainnet"
else
    echo "   near call $ACCOUNT_NAME.testnet new '{\"owner_id\": \"your-account.testnet\"}' --accountId your-account.testnet"
fi
echo ""
echo "2. Add supported tokens:"
if [ "$NETWORK" = "mainnet" ]; then
    echo "   near call $ACCOUNT_NAME.near set_token_support '{\"token\": \"usdc.near\", \"symbol\": \"USDC\", \"decimals\": 6, \"total_supply\": \"1000000000000\"}' --accountId your-account.near --networkId mainnet"
else
    echo "   near call $ACCOUNT_NAME.testnet set_token_support '{\"token\": \"usdc.fakes.testnet\", \"symbol\": \"USDC\", \"decimals\": 6, \"total_supply\": \"1000000000000\"}' --accountId your-account.testnet"
fi 