// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import "../src/CrossChainBridge.sol";
import "../src/YieldFarming.sol";

contract DeployScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        
        vm.startBroadcast(deployerPrivateKey);

        // Deploy CrossChainBridge
        CrossChainBridge bridge = new CrossChainBridge();
        console.log("CrossChainBridge deployed at:", address(bridge));

        // Deploy YieldFarming
        YieldFarming yieldFarming = new YieldFarming();
        console.log("YieldFarming deployed at:", address(yieldFarming));

        vm.stopBroadcast();
    }
} 