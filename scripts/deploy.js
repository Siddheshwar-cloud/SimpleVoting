const hre = require("hardhat");

async function main() {
  const SimpleVoting = await hre.ethers.getContractFactory("SimpleVoting");

  const voting = await SimpleVoting.deploy();
  await voting.waitForDeployment();

  console.log(
    "SimpleVoting deployed to:",
    await voting.getAddress()
  );
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
