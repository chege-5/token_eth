require("@nomicfoundation/hardhat-toolbox");

module.exports = {
  solidity: "0.8.28",
  networks: {
    hardhat: {},
    bscTestnet: {
      url: "https://data-seed-prebsc-1-s1.binance.org:8545/",
      accounts: ["ea33785e02cf26498687d5d30fde0eb5bd627be3fb8b09ca3bee96c8d04e249a"]
    },
    bscMainnet: {
      url: "https://bsc-dataseed.binance.org/",
      accounts: ["ea33785e02cf26498687d5d30fde0eb5bd627be3fb8b09ca3bee96c8d04e249a"]
    }
  }
};
