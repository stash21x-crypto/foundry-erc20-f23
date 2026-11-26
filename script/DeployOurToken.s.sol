// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {OurToken} from "../src/OurToken.sol";

/// @title DeployOurToken
/// @notice Foundry deployment script for `OurToken`.
contract DeployOurToken is Script {
    /// @notice The initial token supply minted during deployment.
    uint256 public constant INITIAL_SUPPLY = 1000 ether;

    /// @notice Deploys a new `OurToken` contract.
    /// @return token The deployed token contract.
    function run() external returns (OurToken) {
        vm.startBroadcast();
        OurToken token = new OurToken(INITIAL_SUPPLY);
        vm.stopBroadcast();
        return token;
    }
}
