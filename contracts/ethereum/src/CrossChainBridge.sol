// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {Pausable} from "@openzeppelin/contracts/utils/Pausable.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract CrossChainBridge is ReentrancyGuard, Pausable, Ownable {
    struct Swap {
        address user;
        address fromToken;
        address toToken;
        uint256 fromAmount;
        uint256 toAmount;
        uint256 deadline;
        bool executed;
        bool cancelled;
    }

    mapping(bytes32 => Swap) public swaps;
    mapping(address => bool) public supportedTokens;
    mapping(address => uint256) public fees;

    uint256 public constant MIN_DEADLINE = 300; // 5 minutes
    uint256 public constant MAX_DEADLINE = 3600; // 1 hour

    event SwapInitiated(
        bytes32 indexed swapId,
        address indexed user,
        address fromToken,
        address toToken,
        uint256 fromAmount,
        uint256 toAmount,
        uint256 deadline
    );

    event SwapExecuted(bytes32 indexed swapId, address indexed user);
    event SwapCancelled(bytes32 indexed swapId, address indexed user);
    event TokenSupported(address indexed token, bool supported);
    event FeeUpdated(address indexed token, uint256 fee);

    constructor() Ownable(msg.sender) {}

    function initiateSwap(
        address fromToken,
        address toToken,
        uint256 fromAmount,
        uint256 toAmount,
        uint256 deadline
    ) external nonReentrant whenNotPaused returns (bytes32) {
        require(supportedTokens[fromToken], "Token not supported");
        require(supportedTokens[toToken], "Token not supported");
        require(
            deadline >= block.timestamp + MIN_DEADLINE,
            "Deadline too short"
        );
        require(
            deadline <= block.timestamp + MAX_DEADLINE,
            "Deadline too long"
        );
        require(fromAmount > 0, "Amount must be greater than 0");

        bytes32 swapId = keccak256(
            abi.encodePacked(
                msg.sender,
                fromToken,
                toToken,
                fromAmount,
                toAmount,
                deadline,
                block.chainid
            )
        );

        require(swaps[swapId].user == address(0), "Swap already exists");

        swaps[swapId] = Swap({
            user: msg.sender,
            fromToken: fromToken,
            toToken: toToken,
            fromAmount: fromAmount,
            toAmount: toAmount,
            deadline: deadline,
            executed: false,
            cancelled: false
        });

        // Transfer tokens from user to contract
        IERC20(fromToken).transferFrom(msg.sender, address(this), fromAmount);

        emit SwapInitiated(
            swapId,
            msg.sender,
            fromToken,
            toToken,
            fromAmount,
            toAmount,
            deadline
        );

        return swapId;
    }

    function executeSwap(bytes32 swapId) external nonReentrant whenNotPaused {
        Swap storage swap = swaps[swapId];
        require(swap.user != address(0), "Swap does not exist");
        require(!swap.executed, "Swap already executed");
        require(!swap.cancelled, "Swap already cancelled");
        require(block.timestamp <= swap.deadline, "Swap expired");

        swap.executed = true;

        // Transfer tokens to user
        IERC20(swap.toToken).transfer(swap.user, swap.toAmount);

        emit SwapExecuted(swapId, swap.user);
    }

    function cancelSwap(bytes32 swapId) external nonReentrant {
        Swap storage swap = swaps[swapId];
        require(swap.user == msg.sender, "Not swap owner");
        require(!swap.executed, "Swap already executed");
        require(!swap.cancelled, "Swap already cancelled");
        require(block.timestamp > swap.deadline, "Swap not expired");

        swap.cancelled = true;

        // Return tokens to user
        IERC20(swap.fromToken).transfer(swap.user, swap.fromAmount);

        emit SwapCancelled(swapId, msg.sender);
    }

    function setTokenSupport(address token, bool supported) external onlyOwner {
        supportedTokens[token] = supported;
        emit TokenSupported(token, supported);
    }

    function setFee(address token, uint256 fee) external onlyOwner {
        fees[token] = fee;
        emit FeeUpdated(token, fee);
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }

    function emergencyWithdraw(
        address token,
        uint256 amount
    ) external onlyOwner {
        IERC20(token).transfer(owner(), amount);
    }
}
