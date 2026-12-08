// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/security/ReentrancyGuard.sol";

/// @title Liquid Staking
/// @notice Liquid staking protocol issuing receipt tokens for staked assets
contract LiquidStaking is ERC20, ReentrancyGuard {
    IERC20 public stakingToken;
    uint256 public totalStaked;
    uint256 public rewardRate = 100;
    uint256 public lastRewardBlock;
    uint256 public accumulatedRewardPerShare;

    struct UnstakeRequest { uint256 amount; uint256 requestBlock; bool processed; }
    mapping(address => UnstakeRequest[]) public unstakeRequests;
    uint256 public constant UNSTAKE_DELAY = 100;

    event Staked(address indexed user, uint256 amount, uint256 receiptTokens);
    event UnstakeRequested(address indexed user, uint256 amount);
    event UnstakeCompleted(address indexed user, uint256 amount);

    constructor(address _stakingToken) ERC20("Liquid Stake", "lSTAKE") {
        stakingToken = IERC20(_stakingToken);
        lastRewardBlock = block.number;
    }

    function stake(uint256 amount) external nonReentrant {
        require(amount > 0, "Zero amount");
        _updateRewards();
        stakingToken.transferFrom(msg.sender, address(this), amount);
        uint256 receiptTokens = totalStaked == 0 ? amount : (amount * totalSupply()) / totalStaked;
        _mint(msg.sender, receiptTokens);
        totalStaked += amount;
        emit Staked(msg.sender, amount, receiptTokens);
    }

    function requestUnstake(uint256 receiptAmount) external nonReentrant {
        require(balanceOf(msg.sender) >= receiptAmount, "Insufficient balance");
        _updateRewards();
        uint256 tokenAmount = (receiptAmount * totalStaked) / totalSupply();
        _burn(msg.sender, receiptAmount);
        totalStaked -= tokenAmount;
        unstakeRequests[msg.sender].push(UnstakeRequest(tokenAmount, block.number, false));
        emit UnstakeRequested(msg.sender, tokenAmount);
    }

    function completeUnstake(uint256 requestIndex) external nonReentrant {
        UnstakeRequest storage req = unstakeRequests[msg.sender][requestIndex];
        require(!req.processed, "Already processed");
        require(block.number >= req.requestBlock + UNSTAKE_DELAY, "Delay not passed");
        req.processed = true;
        stakingToken.transfer(msg.sender, req.amount);
        emit UnstakeCompleted(msg.sender, req.amount);
    }

    function getPendingRewards() external view returns (uint256) {
        return (totalStaked * rewardRate * (block.number - lastRewardBlock)) / 10000;
    }

    function _updateRewards() internal {
        if (totalStaked > 0) {
            uint256 rewards = (totalStaked * rewardRate * (block.number - lastRewardBlock)) / 10000;
            accumulatedRewardPerShare += rewards;
        }
        lastRewardBlock = block.number;
    }
}
