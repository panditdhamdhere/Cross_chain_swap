// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/utils/Pausable.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract YieldFarming is ReentrancyGuard, Pausable, Ownable {
    struct Pool {
        address token0;
        address token1;
        uint256 totalStaked;
        uint256 rewardRate;
        uint256 lastUpdateTime;
        uint256 rewardPerTokenStored;
        bool active;
    }

    struct UserStake {
        uint256 amount;
        uint256 rewardDebt;
        uint256 lastClaimTime;
    }

    mapping(uint256 => Pool) public pools;
    mapping(uint256 => mapping(address => UserStake)) public userStakes;
    mapping(address => uint256) public userRewards;
    
    uint256 public poolCount;
    uint256 public constant REWARD_DURATION = 30 days;
    
    event PoolCreated(uint256 indexed poolId, address token0, address token1);
    event Staked(uint256 indexed poolId, address indexed user, uint256 amount);
    event Unstaked(uint256 indexed poolId, address indexed user, uint256 amount);
    event RewardsClaimed(uint256 indexed poolId, address indexed user, uint256 amount);

    constructor() Ownable(msg.sender) {
    }

    function createPool(
        address token0,
        address token1,
        uint256 rewardRate
    ) external onlyOwner returns (uint256) {
        require(token0 != token1, "Tokens must be different");
        require(rewardRate > 0, "Reward rate must be positive");

        uint256 poolId = poolCount++;
        
        pools[poolId] = Pool({
            token0: token0,
            token1: token1,
            totalStaked: 0,
            rewardRate: rewardRate,
            lastUpdateTime: block.timestamp,
            rewardPerTokenStored: 0,
            active: true
        });

        emit PoolCreated(poolId, token0, token1);
        return poolId;
    }

    function stake(uint256 poolId, uint256 amount) external nonReentrant whenNotPaused {
        Pool storage pool = pools[poolId];
        require(pool.active, "Pool not active");
        require(amount > 0, "Amount must be greater than 0");

        _updateRewards(poolId, msg.sender);

        UserStake storage userStake = userStakes[poolId][msg.sender];
        userStake.amount += amount;
        pool.totalStaked += amount;

        IERC20(pool.token0).transferFrom(msg.sender, address(this), amount);

        emit Staked(poolId, msg.sender, amount);
    }

    function unstake(uint256 poolId, uint256 amount) external nonReentrant {
        Pool storage pool = pools[poolId];
        UserStake storage userStake = userStakes[poolId][msg.sender];
        
        require(userStake.amount >= amount, "Insufficient staked amount");

        _updateRewards(poolId, msg.sender);

        userStake.amount -= amount;
        pool.totalStaked -= amount;

        IERC20(pool.token0).transfer(msg.sender, amount);

        emit Unstaked(poolId, msg.sender, amount);
    }

    function claimRewards(uint256 poolId) external nonReentrant {
        _updateRewards(poolId, msg.sender);
        
        uint256 rewards = userRewards[msg.sender];
        require(rewards > 0, "No rewards to claim");

        userRewards[msg.sender] = 0;
        userStakes[poolId][msg.sender].lastClaimTime = block.timestamp;

        // Transfer reward tokens (assuming token1 is the reward token)
        Pool storage pool = pools[poolId];
        IERC20(pool.token1).transfer(msg.sender, rewards);

        emit RewardsClaimed(poolId, msg.sender, rewards);
    }

    function _updateRewards(uint256 poolId, address user) internal {
        Pool storage pool = pools[poolId];
        UserStake storage userStake = userStakes[poolId][user];

        if (pool.totalStaked > 0) {
            uint256 timeElapsed = block.timestamp - pool.lastUpdateTime;
            uint256 rewards = timeElapsed * pool.rewardRate;
            pool.rewardPerTokenStored += (rewards * 1e18) / pool.totalStaked;
        }

        pool.lastUpdateTime = block.timestamp;

        if (userStake.amount > 0) {
            uint256 earned = (userStake.amount * (pool.rewardPerTokenStored - userStake.rewardDebt)) / 1e18;
            userRewards[user] += earned;
        }

        userStake.rewardDebt = pool.rewardPerTokenStored;
    }

    function getPoolInfo(uint256 poolId) external view returns (
        address token0,
        address token1,
        uint256 totalStaked,
        uint256 rewardRate,
        bool active
    ) {
        Pool storage pool = pools[poolId];
        return (
            pool.token0,
            pool.token1,
            pool.totalStaked,
            pool.rewardRate,
            pool.active
        );
    }

    function getUserStake(uint256 poolId, address user) external view returns (
        uint256 amount,
        uint256 pendingRewards
    ) {
        UserStake storage userStake = userStakes[poolId][user];
        Pool storage pool = pools[poolId];

        uint256 rewardPerToken = pool.rewardPerTokenStored;
        if (pool.totalStaked > 0) {
            uint256 timeElapsed = block.timestamp - pool.lastUpdateTime;
            uint256 rewards = timeElapsed * pool.rewardRate;
            rewardPerToken += (rewards * 1e18) / pool.totalStaked;
        }

        uint256 earned = (userStake.amount * (rewardPerToken - userStake.rewardDebt)) / 1e18;
        uint256 totalRewards = userRewards[user] + earned;

        return (userStake.amount, totalRewards);
    }

    function pause() external onlyOwner {
        _pause();
    }

    function unpause() external onlyOwner {
        _unpause();
    }
} 