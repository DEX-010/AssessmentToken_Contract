// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract AssessmentToken is ERC20, Ownable {
    uint8 private immutable _tokenDecimals = 16;

    constructor(uint256 initialSupply, address initialOwner)
        ERC20("AssessmentToken", "AST")
        Ownable(initialOwner)
    {
        _mint(msg.sender, initialSupply * 10**_tokenDecimals);
    }

    function decimals() public view virtual override returns (uint8) {
        return _tokenDecimals;
    }

    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
    }
}