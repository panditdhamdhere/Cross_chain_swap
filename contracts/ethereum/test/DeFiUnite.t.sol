// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/CrossChainBridge.sol";
import "../src/YieldFarming.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

// Mock ERC20 token for testing
contract MockToken is ERC20 {
    constructor(string memory name, string memory symbol) ERC20(name, symbol) {
        _mint(msg.sender, 1000000 * 10**decimals());
    }
}

contract DeFiUniteTest is Test {
    CrossChainBridge public bridge;
    YieldFarming public yieldFarming;
    MockToken public tokenA;
    MockToken public tokenB;
    
    address public user1 = address(0x1);
    address public user2 = address(0x2);
    address public owner = address(this);

    function setUp() public {
        // Deploy contracts
        bridge = new CrossChainBridge();
        yieldFarming = new YieldFarming();
        
        // Deploy mock tokens
        tokenA = new MockToken("Token A", "TKA");
        tokenB = new MockToken("Token B", "TKB");
        
        // Setup initial state
        bridge.setTokenSupport(address(tokenA), true);
        bridge.setTokenSupport(address(tokenB), true);
        bridge.setFee(address(tokenA), 100); // 0.01% fee
        bridge.setFee(address(tokenB), 100); // 0.01% fee
        
        // Create a yield farming pool
        yieldFarming.createPool(address(tokenA), address(tokenB), 1000);
        
        // Give tokens to users
        tokenA.transfer(user1, 1000 * 10**tokenA.decimals());
        tokenA.transfer(user2, 1000 * 10**tokenA.decimals());
        tokenB.transfer(user1, 1000 * 10**tokenB.decimals());
        tokenB.transfer(user2, 1000 * 10**tokenB.decimals());
        
        // Give reward tokens to yield farming contract
        tokenB.transfer(address(yieldFarming), 10000 * 10**tokenB.decimals());
    }

    function testCrossChainBridgeInitiateSwap() public {
        uint256 amount = 100 * 10**tokenA.decimals();
        uint256 deadline = block.timestamp + 3600;
        
        vm.startPrank(user1);
        tokenA.approve(address(bridge), amount);
        
        bytes32 swapId = bridge.initiateSwap(
            address(tokenA),
            address(tokenB),
            amount,
            amount * 95 / 100, // 5% slippage
            deadline
        );
        
        vm.stopPrank();
        
        assertTrue(swapId != bytes32(0), "Swap ID should not be zero");
        
        (address swapUser, address fromToken, address toToken, uint256 fromAmount, uint256 toAmount, uint256 swapDeadline, bool executed, bool cancelled) = bridge.swaps(swapId);
        assertEq(swapUser, user1, "Swap user should match");
        assertEq(fromToken, address(tokenA), "From token should match");
        assertEq(toToken, address(tokenB), "To token should match");
        assertEq(fromAmount, amount, "From amount should match");
        assertFalse(executed, "Swap should not be executed");
        assertFalse(cancelled, "Swap should not be cancelled");
    }

    function testYieldFarmingStake() public {
        uint256 stakeAmount = 100 * 10**tokenA.decimals();
        
        vm.startPrank(user1);
        tokenA.approve(address(yieldFarming), stakeAmount);
        
        yieldFarming.stake(0, stakeAmount);
        
        vm.stopPrank();
        
        (uint256 amount, uint256 pendingRewards) = yieldFarming.getUserStake(0, user1);
        assertEq(amount, stakeAmount, "Staked amount should match");
        // Rewards accumulate over time, so we just check that staking worked
        assertEq(amount, stakeAmount, "Staked amount should be correct");
    }

    function testYieldFarmingUnstake() public {
        uint256 stakeAmount = 100 * 10**tokenA.decimals();
        uint256 unstakeAmount = 50 * 10**tokenA.decimals();
        
        vm.startPrank(user1);
        tokenA.approve(address(yieldFarming), stakeAmount);
        
        yieldFarming.stake(0, stakeAmount);
        
        // Fast forward time to accumulate rewards
        vm.warp(block.timestamp + 1 days);
        
        yieldFarming.unstake(0, unstakeAmount);
        
        vm.stopPrank();
        
        (uint256 amount, ) = yieldFarming.getUserStake(0, user1);
        assertEq(amount, stakeAmount - unstakeAmount, "Remaining stake should be correct");
    }

    function testYieldFarmingClaimRewards() public {
        uint256 stakeAmount = 100 * 10**tokenA.decimals();
        
        vm.startPrank(user1);
        tokenA.approve(address(yieldFarming), stakeAmount);
        
        yieldFarming.stake(0, stakeAmount);
        
        // Fast forward time to accumulate rewards
        vm.warp(block.timestamp + 1 days);
        
        uint256 balanceBefore = tokenB.balanceOf(user1);
        yieldFarming.claimRewards(0);
        uint256 balanceAfter = tokenB.balanceOf(user1);
        
        vm.stopPrank();
        
        assertGt(balanceAfter, balanceBefore, "Should receive rewards");
    }

    function testCrossChainBridgeExecuteSwap() public {
        uint256 amount = 100 * 10**tokenA.decimals();
        uint256 deadline = block.timestamp + 3600;
        
        vm.startPrank(user1);
        tokenA.approve(address(bridge), amount);
        
        bytes32 swapId = bridge.initiateSwap(
            address(tokenA),
            address(tokenB),
            amount,
            amount * 95 / 100,
            deadline
        );
        
        vm.stopPrank();
        
        // Transfer tokens to bridge (simulating cross-chain transfer)
        tokenB.transfer(address(bridge), amount * 95 / 100);
        
        // Execute swap
        bridge.executeSwap(swapId);
        
        (,,,,,, bool executed,) = bridge.swaps(swapId);
        assertTrue(executed, "Swap should be executed");
    }

    function testCrossChainBridgeCancelSwap() public {
        uint256 amount = 100 * 10**tokenA.decimals();
        uint256 deadline = block.timestamp + 3600;
        
        vm.startPrank(user1);
        tokenA.approve(address(bridge), amount);
        
        bytes32 swapId = bridge.initiateSwap(
            address(tokenA),
            address(tokenB),
            amount,
            amount * 95 / 100,
            deadline
        );
        
        vm.stopPrank();
        
        // Fast forward past deadline
        vm.warp(block.timestamp + 3601);
        
        vm.prank(user1);
        bridge.cancelSwap(swapId);
        
        (,,,,,,, bool cancelled) = bridge.swaps(swapId);
        assertTrue(cancelled, "Swap should be cancelled");
    }

    function test_RevertWhen_UnsupportedToken() public {
        MockToken unsupportedToken = new MockToken("Unsupported", "UNS");
        
        vm.startPrank(user1);
        unsupportedToken.approve(address(bridge), 100);
        
        vm.expectRevert("Token not supported");
        bridge.initiateSwap(
            address(unsupportedToken),
            address(tokenB),
            100,
            95,
            block.timestamp + 3600
        );
        
        vm.stopPrank();
    }

    function test_RevertWhen_InsufficientStake() public {
        vm.startPrank(user1);
        tokenA.approve(address(yieldFarming), 1000);
        
        vm.expectRevert("Insufficient staked amount");
        yieldFarming.unstake(0, 1000);
        
        vm.stopPrank();
    }
} 