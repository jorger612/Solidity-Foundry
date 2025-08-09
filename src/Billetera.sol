// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

contract Billetera {
    address payable public owner;

    constructor() payable {
        owner = payable(msg.sender);
    }

    receive() external payable {}

    function retirar(uint256 cantidad) external {
        require(msg.sender == owner, "No eres el Owner");
        payable(msg.sender).transfer(cantidad);
    }

    function setOwner(address _owner) external {
        require(msg.sender == owner, "No eres el Owner");
        owner = payable(_owner);
    }
}
