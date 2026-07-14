// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Script} from "forge-std/Script.sol";

contract HelperConfig is Script {
    error HelperConfig__UnsupportedChain();

    struct NetworkConfig {
        uint256 initialSupply;
    }
    uint256 public constant ANVIL_CHAIN_ID = 31337;
    uint256 public constant SEPOLIA_CHAIN_ID = 11155111;
    uint256 public constant MAINNET_CHAIN_ID = 1;
    uint256 public constant BASE_SEPOLIA_CHAIN_ID = 84532;
    uint256 public constant DEFAULT_ANVIL_INITIAL_SUPPLY = 1_000_000;

    NetworkConfig public activeNetworkConfig;

    constructor() {
        activeNetworkConfig = getConfigByChainId(block.chainid);
    }

    function getConfigByChainId(uint256 chainId) public pure returns (NetworkConfig memory) {
        if (chainId == SEPOLIA_CHAIN_ID) {
            return getSepoliaConfig();
        } else if (chainId == MAINNET_CHAIN_ID) {
            return getMainnetConfig();
        } else if (chainId == BASE_SEPOLIA_CHAIN_ID) {
            return getBaseSepoliaConfig();
        } else if (chainId == ANVIL_CHAIN_ID) {
            return getAnvilConfig();
        } else {
            revert HelperConfig__UnsupportedChain();
        }
    }

    function getSepoliaConfig() public pure returns (NetworkConfig memory) {
        return NetworkConfig({initialSupply: 1_000_000});
    }

    function getMainnetConfig() public pure returns (NetworkConfig memory) {
        return NetworkConfig({initialSupply: 1_000_000});
    }

    function getBaseSepoliaConfig() public pure returns (NetworkConfig memory){
        return NetworkConfig({initialSupply: 1_000_000});
    }
    function getAnvilConfig() public pure returns (NetworkConfig memory) {
        return NetworkConfig({initialSupply: DEFAULT_ANVIL_INITIAL_SUPPLY});       
    }
}