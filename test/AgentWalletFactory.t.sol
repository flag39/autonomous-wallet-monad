// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/AgentWalletFactory.sol";
import "../src/AgentWallet.sol";

contract AgentWalletFactoryTest is Test {
    AgentWalletFactory public factory;
    address public user = address(0x123);
    
    function setUp() public {
        factory = new AgentWalletFactory();
    }
    
    function testCreateAgentWallet() public {
        address agentAddress = factory.createAgentWallet(user);
        
        assertTrue(agentAddress != address(0));
        assertEq(factory.userAgents(user), agentAddress);
        assertEq(factory.getAgentCount(), 1);
    }
    
    function testCannotCreateDuplicateWallet() public {
        factory.createAgentWallet(user);
        
        vm.expectRevert("Agent wallet already exists");
        factory.createAgentWallet(user);
    }
}
