// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {AssessmentToken} from "../../src/AssessmentToken.sol";
import {HelperConfig} from "../../script/HelperConfig.s.sol"; 
import {console} from "forge-std/console.sol";         

contract AssessmentTokenTest is Test {
    // Local accounts
    address deployer;
    address dex;
    address onyx;

    // Contracts
    AssessmentToken token;
    HelperConfig helperConfig;

    // Test parameters
    uint256 initialSupplyWhole;
    uint256 startingBalanceWhole = 1_000;

    // convenience events for expectEmit usage
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed owner, address indexed spender, uint256 value);

    function setUp() public {
        // Deterministic addresses
        deployer = makeAddr("Deployer");
        dex = makeAddr("Dex");
        onyx = makeAddr("Onyx");

        // Helper config to read initial supply
        helperConfig = new HelperConfig();
        initialSupplyWhole = helperConfig.activeNetworkConfig();
        vm.prank(deployer);
        token = new AssessmentToken(initialSupplyWhole, deployer);

        // Transfer some tokens to Dex for testing transfers
        uint256 startingBalance = toTokenUnits(startingBalanceWhole);
        vm.prank(deployer);
        token.transfer(dex, startingBalance);
    }

    /// @dev convert whole token units to smallest unit using token.decimals()
    function toTokenUnits(uint256 wholeUnits) internal view returns (uint256) {
        uint8 d = token.decimals();
        
        uint256 roundedfigure=wholeUnits * (10 ** uint256(d));
        console.log(roundedfigure);
        return roundedfigure;
    }

    function testDeploymentMetadata() public {
        assertEq(token.name(), "AssessmentToken");
        assertEq(token.symbol(), "AST");
        uint8 d = token.decimals();
        assertTrue(d > 0);
        uint256 expectedTotal = initialSupplyWhole * (10 ** uint256(d));
        assertEq(token.totalSupply(), expectedTotal);
    }

    function testHolderBalance() public {
        uint256 expected = toTokenUnits(startingBalanceWhole);
        assertEq(token.balanceOf(dex), expected);
    }

    function testTransferFailsWhenInsufficientBalance() public {
        // onyx has no tokens
        uint256 amount = toTokenUnits(10);
        vm.prank(onyx);
        vm.expectRevert(); // revert for insufficient balance
        token.transfer(deployer, amount);
    }

    function testApproveAndTransferFrom() public {
        uint256 approveAmount = toTokenUnits(500);

        // Deployer approves Onyx to spend
        vm.prank(deployer);
        bool ok = token.approve(onyx, approveAmount);
        assertTrue(ok);

        // Check allowance
        uint256 allowance = token.allowance(deployer, onyx);
        assertEq(allowance, approveAmount);

        // Onyx transfers some on behalf of deployer
        vm.prank(onyx);
        bool moved = token.transferFrom(deployer, dex, toTokenUnits(100));
        assertTrue(moved);

        // Allowance decreased
        uint256 left = token.allowance(deployer, onyx);
        assertEq(left, approveAmount - toTokenUnits(100));
    }

    function testTransferEmitsEvent() public {
        uint256 amount = toTokenUnits(10);

        vm.prank(deployer);
        vm.expectEmit(true, true, false, true);
        emit Transfer(deployer, onyx, amount);
        token.transfer(onyx, amount);

        assertEq(token.balanceOf(onyx), amount);
    }

    function testDecimalsAreUsedInScaling() public {
        uint8 d = token.decimals();
        uint256 scaled = toTokenUnits(1);
        assertEq(scaled, 1 * (10 ** uint256(d)));
    }
}