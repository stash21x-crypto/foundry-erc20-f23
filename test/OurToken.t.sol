// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {ManualToken} from "../src/ManualToken.sol";
import {OurToken} from "../src/OurToken.sol";

/// @title OurTokenTest
/// @notice Integration tests for the token and deployment script.
contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");

    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        vm.prank(msg.sender);
        ourToken.transfer(bob, STARTING_BALANCE);
    }

    function testBobBalance() public view {
        assertEq(STARTING_BALANCE, ourToken.balanceOf(bob));
    }

    function testAllowances() public {
        uint256 initialAllowance = 1000 ether;

        // Bob approves Alice to spend tokens on her behalf
        vm.prank(bob);
        ourToken.approve(alice, initialAllowance);

        uint256 transferAmount = 500;

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount);

        assertEq(ourToken.balanceOf(alice), transferAmount);
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);
        assertEq(ourToken.allowance(bob, alice), initialAllowance - transferAmount);
    }

    function testTransferFailsIfNotEnoughBalance() public {
        vm.prank(bob);
        vm.expectRevert();
        ourToken.transfer(alice, STARTING_BALANCE + 1);
    }

    function testTransferFromFailsWithoutApproval() public {
        vm.prank(alice);
        vm.expectRevert();
        ourToken.transferFrom(bob, alice, 1);
    }

    function testTransferFromFailsIfAllowanceTooLow() public {
        vm.prank(bob);
        ourToken.approve(alice, 100);

        vm.prank(alice);
        vm.expectRevert();
        ourToken.transferFrom(bob, alice, 200);
    }

    function testTotalSupply() public view {
        assertEq(ourToken.totalSupply(), deployer.INITIAL_SUPPLY());
    }

    function testFuzzTransfer(uint256 amount) public {
        amount = bound(amount, 0, STARTING_BALANCE);

        vm.prank(bob);
        ourToken.transfer(alice, amount);

        assertEq(ourToken.balanceOf(alice), amount);
    }

    function testTokenMetadata() public view {
        assertEq(ourToken.name(), "OurToken");
        assertEq(ourToken.symbol(), "OT");
        assertEq(ourToken.decimals(), 18);
    }
}

/// @title ManualTokenTest
/// @notice Tests the educational manual token implementation.
contract ManualTokenTest is Test {
    ManualToken public token;
    address public alice;
    address public bob;

    function setUp() public {
        token = new ManualToken();
        alice = makeAddr("manual-alice");
        bob = makeAddr("manual-bob");
    }

    function testManualTokenSupplyAndDeployerBalance() public view {
        assertEq(token.totalSupply(), 100 ether);
        assertEq(token.balanceOf(address(this)), 100 ether);
    }

    function testManualTransfer() public {
        vm.prank(address(this));
        token.transfer(alice, 25 ether);

        assertEq(token.balanceOf(address(this)), 75 ether);
        assertEq(token.balanceOf(alice), 25 ether);
    }

    function testManualTransferFailsForInsufficientBalance() public {
        vm.prank(bob);
        vm.expectRevert();
        token.transfer(alice, 1);
    }

    function testManualTransferFailsForZeroRecipient() public {
        vm.expectRevert();
        token.transfer(address(0), 1 ether);
    }
}
