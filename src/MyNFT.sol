// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title MyNFT
 * @notice OpenZeppelin ERC-721 collection with owner-restricted sequential minting starting at token ID 1.
 */
contract MyNFT is ERC721, Ownable {
    error ZeroAddress();

    uint256 private _nextTokenId = 1;

    event Minted(address indexed to, uint256 indexed tokenId);

    constructor() ERC721("MyNFT", "MNFT") Ownable(msg.sender) {}

    /// @notice Mint a new NFT with a unique sequentially incrementing token ID to `to`.
    function mint(address to) external onlyOwner returns (uint256 tokenId) {
        if (to == address(0)) revert ZeroAddress();

        tokenId = _nextTokenId++;
        emit Minted(to, tokenId);

        _safeMint(to, tokenId);
    }

    /// @notice Returns the total number of NFTs minted so far.
    function totalMinted() external view returns (uint256) {
        return _nextTokenId - 1;
    }
}
