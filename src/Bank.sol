// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Bank {
    address public owner;
    mapping(address => uint256) public balances;

    constructor() {
        owner = msg.sender;
    }

    function deposit() public payable {
        require(msg.value > 0, "Send some ETH");
        balances[msg.sender] += msg.value;
    }

    function withdraw() public {
        require(msg.sender == owner, "Only owner");
        uint256 amount = address(this).balance;
        require(amount > 0, "No balance");
        payable(owner).transfer(amount);
    }
}
