// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {console} from "forge-std/console.sol";

import {Script} from "forge-std/Script.sol";

import {AssessmentToken} from "../src/AssessmentToken.sol";

contract DeployAssessmentToken is Script {
    function run() external {
        uint256 initialSupply = 1000_000 ether;
        vm.startBroadcast();
        AssessmentToken token = new AssessmentToken(initialSupply, msg.sender);
        vm.stopBroadcast();
        console.log("Deployed token:", address(token));
    }
}