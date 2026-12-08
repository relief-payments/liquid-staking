const { ethers } = require("hardhat");

async function main() {
  console.log("Deploying LiquidStaking...");

  const Factory = await ethers.getContractFactory("LiquidStaking");
  const contract = await Factory.deploy();
  await contract.deployed();

  console.log("LiquidStaking deployed to:", contract.address);
}

main().then(() => process.exit(0)).catch((error) => { console.error(error); process.exit(1); });
