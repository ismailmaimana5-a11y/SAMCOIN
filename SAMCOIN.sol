
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SAMCOIN {
    string public name = "SAMCOIN";
    string public symbol = "SAM";
    uint8 public decimals = 18;

    uint256 public totalSupply = 1_000_000 * 10**18;

    mapping(address => uint256) public balanceOf;

    constructor() {
        balanceOf[msg.sender] = totalSupply;
    }

    event Transfer(
        address indexed from,
        address indexed to,
        uint256 value
    );

    function transfer(
        address to,
        uint256 amount
    ) public returns (bool) {
        require(to != address(0), "Invalid address");
        require(balanceOf[msg.sender] >= amount, "Insufficient balance");

        balanceOf[msg.sender] -= amount;
        balanceOf[to] += amount;

        emit Transfer(msg.sender, to, amount);

        return true;
    }
}
