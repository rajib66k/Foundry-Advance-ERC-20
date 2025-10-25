// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {Test} from "forge-std/Test.sol";
import {DeployOurToken} from "script/DeployOurToken.s.sol";
import {OurToken} from "src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployOurToken;

    address a1 = makeAddr("a1");
    address a2 = makeAddr("a2");

    uint256 public constant STARTING_BALANCE = 100 ether;

    function setUp() public {
        deployOurToken = new DeployOurToken();
        ourToken = deployOurToken.run();

        vm.prank(msg.sender);
        ourToken.transfer(a1, STARTING_BALANCE);
    }

    function testBalanceOfa1() public view {
        assert(STARTING_BALANCE == ourToken.balanceOf(a1));
    }

    function testAllowancesWorks() public {
        uint256 initaialAllowances = 100 ether;
        uint256 transferAmount = 50 ether;

        // a1 allowed a2 to spend on behalf of a1
        vm.prank(a1);
        ourToken.approve(a2, initaialAllowances);

        vm.prank(a2);
        ourToken.transferFrom(a1, a2, transferAmount);

        assert(ourToken.balanceOf(a2) == transferAmount);
        assert(ourToken.balanceOf(a1) == initaialAllowances - transferAmount);
    }
}
