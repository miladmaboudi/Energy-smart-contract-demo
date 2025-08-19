# energy-smart-contract-demo

A minimal Solidity demo contract for peer-to-peer energy offers. This repository contains:

- energy_trade_contract.sol : a minimal, didactic smart contract that lets a seller list an energy bundle and a buyer accept and pay.

## How to run (Remix steps)
1. Open https://remix.ethereum.org in your browser.
2. Create a new file and paste the contents of `energy_trade_contract.sol`.
3. In the Compiler tab, set the Solidity version to 0.8.x and compile the contract.
4. In the Deploy & Run tab, select an environment (e.g. "Injected Web3" to use MetaMask connected to a public testnet). Choose a testnet account with test ETH.
5. Deploy the contract, then use `createOffer` to list an offer (provide kWh and price in Wei). Use `acceptOffer` and send exact Wei amount to accept.

Notes:
- This contract is intentionally minimal for educational purposes. Production systems require token handling, reconciliation, meters/oracles, dispute resolution and security audits.
- Use a public testnet (for example Sepolia or Polygon Mumbai) for testing; ensure you have testnet ETH or MATIC via a faucet.

## Security note
This example is not audited and should not be used in production. It omits oracle integration and dispute resolution.
