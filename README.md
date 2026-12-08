# Liquid Staking

> A liquid staking protocol that issues receipt tokens representing staked assets while earning yield.

## Overview

**Liquid Staking** is a Web3 decentralized application built on Ethereum-compatible blockchains. This project leverages smart contracts to provide trustless, transparent, and decentralized functionality.

## Features

- Receipt token minting
- Auto-compound rewards
- Validator delegation
- Unstake queue

## Architecture

```
liquid-staking/
├── contracts/           # Solidity smart contracts
│   └── LiquidStaking.sol
├── frontend/            # Web3 frontend (HTML/JS)
│   └── index.html
├── scripts/             # Deployment & interaction scripts
│   └── deploy.js
├── test/                # Smart contract tests
│   └── LiquidStaking.test.js
├── .gitignore
├── hardhat.config.js
├── package.json
└── README.md
```

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Smart Contracts | Solidity ^0.8.20 |
| Development Framework | Hardhat |
| Frontend | HTML5, Ethers.js, Web3.js |
| Testing | Chai, Mocha |
| Network | Ethereum / EVM-compatible |

## Installation

```bash
git clone https://github.com/relief-payments/liquid-staking.git
cd liquid-staking
npm install
npx hardhat compile
npx hardhat test
```

## Smart Contract

The core contract `LiquidStaking` is located in `contracts/LiquidStaking.sol`.

## Deployment

```bash
npx hardhat run scripts/deploy.js --network localhost
npx hardhat run scripts/deploy.js --network goerli
```

## License

MIT License

## Links

- **Organization:** [relief-payments](https://github.com/relief-payments)
- **Repository:** [liquid-staking](https://github.com/relief-payments/liquid-staking)

---

Built for the decentralized future.
