// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Script.sol";
import "../src/AgentWalletFactory.sol";
import "../src/StrategyNFT.sol";

contract DeployScript is Script {
    function run() external {
        uint256 deployerPrivateKey = vm.envUint("PRIVATE_KEY");
        address deployer = vm.addr(deployerPrivateKey);
        
        console.log("Deploying from:", deployer);
        console.log("Deployer balance:", deployer.balance);
        
        vm.startBroadcast(deployerPrivateKey);
        
        // Deploy StrategyNFT first
        StrategyNFT strategyNFT = new StrategyNFT();
        console.log("StrategyNFT deployed at:", address(strategyNFT));
        
        // Deploy Factory
        AgentWalletFactory factory = new AgentWalletFactory();
        console.log("AgentWalletFactory deployed at:", address(factory));
        
        vm.stopBroadcast();
        
        console.log("Deployment completed successfully!");
    }
}
