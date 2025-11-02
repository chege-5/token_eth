const hre = require("hardhat");

async function main() {
  const FakeUSDT = await hre.ethers.getContractFactory("FakeUSDT");
  const fakeUSDT = await FakeUSDT.deploy();

  await fakeUSDT.deployed();

  console.log(`Fake USDT deployed to: ${fakeUSDT.address}`);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});
