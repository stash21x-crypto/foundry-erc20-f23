# Foundry ERC20

![Smart Contract Development](https://img.shields.io/badge/Focus-Smart%20Contract%20Development-blue)
![Education](https://img.shields.io/badge/Learning-Cyfrin%20Updraft-orange)
![License](https://img.shields.io/badge/License-MIT%20License-yellow)

A Foundry project containing a standard OpenZeppelin ERC20 token and a small
manual ERC20-style implementation for learning.

## Contracts

- `src/OurToken.sol` — `OurToken` (symbol `OT`) mints a configurable initial
  supply to the deploying address.
- `src/ManualToken.sol` — an educational implementation with a fixed 100-token
  supply, balance lookup, and safe transfers.
- `script/DeployOurToken.s.sol` — deploys `OurToken` with an initial supply of
  1000 ether base units.
- `test/OurToken.t.sol` — unit and fuzz tests for balances, allowances,
  transfers, supply, and deployment.

## Requirements

- Foundry (`forge`, `cast`, and `anvil`)
- Git, for OpenZeppelin and Forge Standard Library dependencies

Install dependencies:

```shell
forge install
```

## Common Commands

```shell
forge build
forge test
forge fmt
forge fmt --check
```

The Makefile provides shortcuts:

```shell
make build
make test
make format
make anvil
make deploy
```

## Deploy Locally

Start an Anvil node:

```shell
make anvil
```

In another terminal, deploy `OurToken`:

```shell
make deploy
```

## Deploy to Sepolia

Set the required environment variables, then run:

```shell
export SEPOLIA_RPC_URL="<rpc-url>"
export ACCOUNT="<keystore-account-name>"
export SENDER="<deployer-address>"
export ETHERSCAN_API_KEY="<etherscan-api-key>"
make deploy-sepolia
```

Foundry documentation: <https://book.getfoundry.sh/>

---

## Acknowledgements

Built following the [Cyfrin Updraft](https://updraft.cyfrin.io/) Foundry DeFi course by Patrick Collins.

---

## License

[MIT](LICENSE)
