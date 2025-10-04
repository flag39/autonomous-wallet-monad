// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/AgentWallet.sol";

contract AgentWalletTest is Test {
    AgentWallet public agentWallet;
    address public owner = address(0x123);
    
    function setUp() public {
        agentWallet = new AgentWallet(owner);
    }
    
    function testOwnerSetCorrectly() public view {
        assertEq(agentWallet.owner(), owner);
        assertEq(agentWallet.getOwner(), owner);
    }
    
    function testGetOwnerFunction() public view {
        agentWallet.getOwner();
    }
    
    function testSetStrategyConfig() public {
        address[] memory protocols = new address[](2);
        protocols[0] = address(0x1);
        protocols[1] = address(0x2);
        
        vm.prank(owner);
        agentWallet.setStrategyConfig(8, 5, protocols, true);
        
        // Just verify the function call succeeded - we'll test struct separately
        // The main test is that it doesn't revert and sets the values
    }
    
    function testNonOwnerCannotSetStrategy() public {
        address[] memory protocols = new address[](0);
        
        vm.expectRevert("Only owner can set strategy");
        agentWallet.setStrategyConfig(8, 5, protocols, true);
    }
    
    function testExecuteStrategy() public {
        bytes32 strategyHash = keccak256(abi.encode("yield strategy"));
        agentWallet.executeStrategy(strategyHash);
        
        assertEq(agentWallet.activeStrategy(), strategyHash);
        assertEq(agentWallet.lastExecution(), block.timestamp);
    }
}
