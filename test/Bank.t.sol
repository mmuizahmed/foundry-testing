// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Bank} from "../src/Bank.sol";

contract BankTest is Test {
    Bank bank;
    address user = makeAddr("user");

    function setUp() public {
        bank = new Bank();
        vm.deal(user, 10 ether);
    }

    function testDeposit() public {
        vm.prank(user);
        bank.deposit{value: 1 ether}();
        assertEq(bank.balances(user), 1 ether);
    }

    function testDepositZeroReverts() public {
        vm.expectRevert("Send some ETH");
        bank.deposit();
    }

    function testOwnerWithdraw() public {
        vm.prank(user);
        bank.deposit{value: 1 ether}();
        uint256 before = address(this).balance;
        bank.withdraw();
        assertEq(address(this).balance, before + 1 ether);
    }

    function testNonOwnerWithdrawReverts() public {
        vm.prank(user);
        bank.deposit{value: 1 ether}();
        vm.prank(user);
        vm.expectRevert("Only owner");
        bank.withdraw();
    }

    receive() external payable {}
}
