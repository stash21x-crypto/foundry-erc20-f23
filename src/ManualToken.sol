// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

/// @title ManualToken
/// @notice A small educational ERC20-style token implementation.
/// @dev This contract deliberately implements only the core balance and transfer behavior.
contract ManualToken {
    mapping(address => uint256) private s_balances;
    uint256 private s_totalSupply;

    event Transfer(address indexed from, address indexed to, uint256 value);

    error InsufficientBalance(address account, uint256 balance, uint256 requested);
    error InvalidRecipient(address recipient);

    /// @notice Creates 100 tokens and assigns all units to the deployer.
    constructor() {
        s_totalSupply = 100 ether;
        s_balances[msg.sender] = s_totalSupply;
    }

    /// @notice Returns the token name.
    /// @return The token name.
    function name() public pure returns (string memory) {
        return "Manual Token";
    }

    /// @notice Returns the fixed total supply.
    /// @return The total token supply in base units.
    function totalSupply() public view returns (uint256) {
        return s_totalSupply;
    }

    /// @notice Returns the number of decimals used by the token.
    /// @return The token decimal count.
    function decimals() public pure returns (uint8) {
        return 18;
    }

    /// @notice Returns the token balance of an account.
    /// @param owner The account to inspect.
    /// @return balance The account's balance in base units.
    function balanceOf(address owner) public view returns (uint256 balance) {
        return s_balances[owner];
    }

    /// @notice Transfers tokens to another account.
    /// @param to The recipient account.
    /// @param amount The number of base units to transfer.
    function transfer(address to, uint256 amount) public {
        if (to == address(0)) revert InvalidRecipient(to);

        uint256 senderBalance = s_balances[msg.sender];
        if (senderBalance < amount) {
            revert InsufficientBalance(msg.sender, senderBalance, amount);
        }

        s_balances[msg.sender] = senderBalance - amount;
        s_balances[to] += amount;
        emit Transfer(msg.sender, to, amount);
    }
}
