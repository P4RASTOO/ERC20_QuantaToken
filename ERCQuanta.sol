// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/master/contracts/token/ERC20/ERC20.sol";

contract QuantaToken is ERC20{
    address public owner;
    modifier onlyOwner(){
        require(msg.sender==owner, "NO");
        _;
    }
    constructor() ERC20("QuantaToken", "QTOK"){
        owner=msg.sender;
        uint initialSupply =1_000_000*10**decimals();
        _mint(owner, initialSupply);
    }
    function mint (address recipient, uint256 amount) public onlyOwner{
        _mint(recipient, amount);
    }
    }
