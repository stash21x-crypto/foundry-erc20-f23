// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";

/// @title OurToken
/// @notice ERC20 token demonstrating deployment with an initial supply.
/// @dev The entire initial supply is minted to the deploying address.
contract OurToken is ERC20 {
    /// @notice Creates the token and mints `initialSupply` to the deployer.
    /// @param initialSupply The number of base units to mint.
    constructor(uint256 initialSupply) ERC20("OurToken", "OT") {
        _mint(msg.sender, initialSupply);
    }
}
