import { ethers } from 'hardhat';

async function main() {
  console.log('🚀 Deploying Ethereum contracts...');

  // Deploy CrossChainBridge
  const CrossChainBridge = await ethers.getContractFactory('CrossChainBridge');
  const crossChainBridge = await CrossChainBridge.deploy();
  await crossChainBridge.waitForDeployment();
  
  const bridgeAddress = await crossChainBridge.getAddress();
  console.log('✅ CrossChainBridge deployed to:', bridgeAddress);

  // Deploy YieldFarming
  const YieldFarming = await ethers.getContractFactory('YieldFarming');
  const yieldFarming = await YieldFarming.deploy();
  await yieldFarming.waitForDeployment();
  
  const yieldAddress = await yieldFarming.getAddress();
  console.log('✅ YieldFarming deployed to:', yieldAddress);

  // Mock token addresses (replace with actual token addresses)
  const mockTokens = {
    ETH: '0x0000000000000000000000000000000000000000',
    USDC: '0xA0b86a33E6441b8C4C8C8C8C8C8C8C8C8C8C8C8',
    USDT: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  };

  // Set supported tokens in bridge
  for (const [symbol, address] of Object.entries(mockTokens)) {
    await crossChainBridge.setTokenSupport(address, true);
    console.log(`✅ Added ${symbol} (${address}) to supported tokens`);
  }

  // Set fees
  await crossChainBridge.setFee(mockTokens.ETH, ethers.parseEther('0.001'));
  await crossChainBridge.setFee(mockTokens.USDC, ethers.parseUnits('1', 6));
  console.log('✅ Set bridge fees');

  console.log('\n📋 Deployment Summary:');
  console.log('CrossChainBridge:', bridgeAddress);
  console.log('YieldFarming:', yieldAddress);
  console.log('\n🔗 Network:', (await ethers.provider.getNetwork()).name);
  console.log('👤 Deployer:', (await ethers.getSigners())[0].address);
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error('❌ Deployment failed:', error);
    process.exit(1);
  }); 