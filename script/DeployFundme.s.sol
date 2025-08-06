//SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import {MockV3Aggregator} from "../test/mocks/MockV3Aggregator.sol";
import {FundMe} from "../src/Fundme.sol";
import {Script} from "forge-std/Script.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

contract DeployFundme is Script {
    function run() external returns (FundMe) {
        HelperConfig helperConfig = new HelperConfig();
        address ethUSDPriceFeed = helperConfig.activeNetworkConfig();
        vm.startBroadcast();
        FundMe fundme = new FundMe(ethUSDPriceFeed);
        vm.stopBroadcast();
        return fundme;
    }
}
