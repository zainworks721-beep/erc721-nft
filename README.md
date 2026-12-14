# MyNFT (ERC-721)

An ERC-721 NFT collection built using OpenZeppelin and Foundry, demonstrating NFT minting, unique token IDs, ownership verification, and transfers.

## Features

- OpenZeppelin `ERC721` (`MyNFT`, symbol `MNFT`) with `Ownable` access control
- Owner-only `mint(address to)` using `_safeMint` and sequential token IDs starting at `1`
- Ownership verification (`ownerOf`), transfers (`transferFrom` / `safeTransferFrom`), and `totalMinted()` tracking

## Usage

```bash
forge build
forge test -vv
forge fmt --check
```
