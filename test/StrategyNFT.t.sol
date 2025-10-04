// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "forge-std/Test.sol";
import "../src/StrategyNFT.sol";

contract StrategyNFTTest is Test {
    StrategyNFT public strategyNFT;
    address public user = address(0x123);

    function setUp() public {
        strategyNFT = new StrategyNFT();
    }

    function testMintStrategy() public {
        bytes32 strategyHash = keccak256(abi.encode("yield farming"));
        
        vm.prank(user);
        uint256 tokenId = strategyNFT.mintStrategy(strategyHash, 8, 5);

        assertEq(tokenId, 0);
        assertEq(strategyNFT.ownerOf(tokenId), user);

        StrategyNFT.StrategyMetadata memory metadata = strategyNFT.getStrategy(tokenId);
        assertEq(metadata.creator, user);
        assertEq(metadata.strategyHash, strategyHash);
        assertEq(metadata.targetAPY, 8);
        assertEq(metadata.riskScore, 5);
        assertEq(metadata.performanceFee, 500);
        assertEq(metadata.isActive, true);
    }

    function testMultipleMints() public {
        vm.prank(user);
        strategyNFT.mintStrategy(keccak256(abi.encode("strategy1")), 10, 3);
        
        vm.prank(user);
        strategyNFT.mintStrategy(keccak256(abi.encode("strategy2")), 12, 7);

        StrategyNFT.StrategyMetadata memory metadata1 = strategyNFT.getStrategy(0);
        StrategyNFT.StrategyMetadata memory metadata2 = strategyNFT.getStrategy(1);

        assertEq(metadata1.targetAPY, 10);
        assertEq(metadata2.targetAPY, 12);
    }
}
