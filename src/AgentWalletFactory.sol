// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "./AgentWallet.sol";

contract AgentWalletFactory {
    mapping(address => address) public userAgents;
    address[] public allAgents;
    
    event AgentWalletCreated(address indexed user, address indexed agentWallet);
    
    function createAgentWallet(address _owner) external returns (address) {
        require(userAgents[_owner] == address(0), "Agent wallet already exists");
        
        AgentWallet agent = new AgentWallet(_owner);
        userAgents[_owner] = address(agent);
        allAgents.push(address(agent));
        
        emit AgentWalletCreated(_owner, address(agent));
        return address(agent);
    }
    
    function getAgentCount() external view returns (uint256) {
        return allAgents.length;
    }
}
