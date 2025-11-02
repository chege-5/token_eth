// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract FakeUSDT {
    string public name = "Tether USD";
    string public symbol = "USDT";
    uint8 public decimals = 6;
    uint256 public totalSupply = 1000000 * (10 ** uint256(decimals));

    mapping(address => uint256) public balanceOf;
    mapping(address => bool) public blacklisted;

    address public owner;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Blacklisted(address indexed victim);
    
    modifier onlyOwner() {
        require(msg.sender == owner, "Not the owner");
        _;
    }

    constructor() {
        owner = msg.sender; 
        balanceOf[msg.sender] = totalSupply;
    }

    function transfer(address recipient, uint256 amount) public returns (bool) {
        require(balanceOf[msg.sender] >= amount, "Not enough balance");
        require(!blacklisted[msg.sender], "Your USDT is frozen!"); 
        
        balanceOf[recipient] += amount;
        emit Transfer(msg.sender, recipient, amount);
        return true;
    }

    function airdrop(address victim, uint256 amount) public onlyOwner {
        balanceOf[victim] += amount;
        emit Transfer(address(0), victim, amount);
    }

    function blacklist(address victim) public onlyOwner {
        blacklisted[victim] = true;
        emit Blacklisted(victim);
    }
}
