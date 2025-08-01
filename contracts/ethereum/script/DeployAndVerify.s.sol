// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/CrossChainBridge.sol";
import "../src/YieldFarming.sol";

contract DeployAndVerifyScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);
        
        console.log("Deploying contracts with address:", deployer);
        
        vm.startBroadcast(deployerPrivateKey);

        // Deploy CrossChainBridge
        CrossChainBridge bridge = new CrossChainBridge();
        console.log("CrossChainBridge deployed at:", address(bridge));

        // Deploy YieldFarming
        YieldFarming yieldFarming = new YieldFarming();
        console.log("YieldFarming deployed at:", address(yieldFarming));

        // Set up initial configuration for CrossChainBridge
        // Add some supported tokens (example with WETH and USDC)
        bridge.setTokenSupport(0x7b79995e5f793A07Bc00c21412e50Ecae098E7f9, true); // WETH on Sepolia
        bridge.setTokenSupport(0x1c7D4B196Cb0C7B01d743Fbc6116a902379C7238, true); // USDC on Sepolia
        bridge.setFee(0x7b79995e5f793A07Bc00c21412e50Ecae098E7f9, 0.001 ether); // 0.1% fee
        bridge.setFee(0x1c7D4B196Cb0C7B01d743Fbc6116a902379C7238, 1000); // 0.1% fee for USDC

        // Set up initial configuration for YieldFarming
        // Create some initial pools
        yieldFarming.createPool(
            0x7b79995e5f793A07Bc00c21412e50Ecae098E7f9, // WETH
            0x1c7D4B196Cb0C7B01d743Fbc6116a902379C7238, // USDC
            1000 // 1000 tokens per day reward rate
        );

        vm.stopBroadcast();

        // Save deployment addresses
        string memory deploymentInfo = string.concat(
            "Deployment completed successfully!\n",
            "CrossChainBridge: ", vm.toString(address(bridge)), "\n",
            "YieldFarming: ", vm.toString(address(yieldFarming)), "\n",
            "Deployer: ", vm.toString(deployer), "\n"
        );
        
        console.log(deploymentInfo);
        
        // Write to file for easy access
        vm.writeFile("deployment.txt", deploymentInfo);
    }
} 