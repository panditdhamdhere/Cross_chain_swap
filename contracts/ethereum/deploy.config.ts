export const DEPLOY_CONFIG = {
  // Network configurations
  networks: {
    sepolia: {
      rpcUrl: process.env.SEPOLIA_RPC_URL || "https://sepolia.infura.io/v3/demo",
      chainId: 11155111,
      explorer: "https://sepolia.etherscan.io"
    },
    mainnet: {
      rpcUrl: process.env.MAINNET_RPC_URL || "https://mainnet.infura.io/v3/demo",
      chainId: 1,
      explorer: "https://etherscan.io"
    }
  },

  // Contract addresses (will be populated after deployment)
  contracts: {
    CrossChainBridge: "",
    YieldFarming: ""
  },

  // Token addresses for testing
  tokens: {
    // Sepolia testnet tokens
    sepolia: {
      WETH: "0x7b79995e5f793A07Bc00c21412e50Ecae098E7f9",
      USDC: "0x1c7D4B196Cb0C7B01d743Fbc6116a902379C7238",
      USDT: "0xaA8E23Fb1079EA71e0a56F48a2aA51851D8433D0"
    },
    // Mainnet tokens
    mainnet: {
      WETH: "0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2",
      USDC: "0xA0b86a33E6441b8C4C8C8C8C8C8C8C8C8C8C8C8",
      USDT: "0xdAC17F958D2ee523a2206206994597C13D831ec7"
    }
  }
}; 