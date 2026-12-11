// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract Logic {
    uint256 public number;

    function setNumber(uint256 _number) public {
        number = _number;
    }
}

contract Main {
    uint256 public number;

    function updateNumber(address _logic, uint256 _number) public {
        (bool success,) = _logic.delegatecall(abi.encodeWithSignature("setNumber(uint256)", _number));

        require(success, "Delegatecall failed");
    }
}

// Delegatecall in Solidity
// delegatecall() ek low-level function hai jo doosre smart contract ka code execute karta hai, lekin storage aur context calling apne contract ka use karta hai.
// Yaani:
// - Code: Doosre contract ka.
// - Storage: Current contract ki.
// - msg.sender: Original caller.
// - msg.value: Original call ki ETH value.
