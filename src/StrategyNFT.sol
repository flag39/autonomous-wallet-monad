// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract StrategyNFT is ERC721 {
    uint256 private _nextTokenId;
    mapping(uint256 => StrategyMetadata) public strategyMetadata;
    
    struct StrategyMetadata {
        address creator;
        bytes32 strategyHash;
        uint256 targetAPY;
        uint256 riskScore;
        uint256 totalValueLocked;
        uint256 performanceFee;
        bool isActive;
    }
    
    event StrategyMinted(
        uint256 indexed tokenId,
        address indexed creator,
        bytes32 strategyHash
    );
    
    constructor() ERC721("AutonomousStrategy", "ASTRAT") {}
    
    function mintStrategy(
        bytes32 _strategyHash,
        uint256 _targetAPY,
        uint256 _riskScore
    ) external returns (uint256) {
        uint256 tokenId = _nextTokenId++;
        _mint(msg.sender, tokenId);
        
        strategyMetadata[tokenId] = StrategyMetadata({
            creator: msg.sender,
            strategyHash: _strategyHash,
            targetAPY: _targetAPY,
            riskScore: _riskScore,
            totalValueLocked: 0,
            performanceFee: 500, // 5%
            isActive: true
        });
        
        emit StrategyMinted(tokenId, msg.sender, _strategyHash);
        return tokenId;
    }
    
    function getStrategy(uint256 tokenId) external view returns (StrategyMetadata memory) {
        return strategyMetadata[tokenId];
    }
}
