// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {IERC721Errors} from "@openzeppelin/contracts/interfaces/IERC6093.sol";
import {MyNFT} from "../src/MyNFT.sol";

contract MyNFTTest is Test {
    MyNFT public nft;

    address public owner = makeAddr("owner");
    address public alice = makeAddr("alice");
    address public bob = makeAddr("bob");
    address public attacker = makeAddr("attacker");

    function setUp() public {
        vm.prank(owner);
        nft = new MyNFT();
    }

    function test_CollectionMetadata() public view {
        assertEq(nft.name(), "MyNFT");
        assertEq(nft.symbol(), "MNFT");
        assertEq(nft.totalMinted(), 0);
    }

    function test_MintNFTWithTokenId1AndTokenId2() public {
        vm.startPrank(owner);
        uint256 firstId = nft.mint(alice);
        uint256 secondId = nft.mint(alice);
        vm.stopPrank();

        assertEq(firstId, 1);
        assertEq(secondId, 2);
        assertTrue(firstId != secondId);
        assertEq(nft.totalMinted(), 2);
        assertEq(nft.ownerOf(1), alice);
        assertEq(nft.ownerOf(2), alice);
        assertEq(nft.balanceOf(alice), 2);
    }

    function test_TransferNFTId1FromAliceToBob() public {
        vm.startPrank(owner);
        nft.mint(alice);
        nft.mint(alice);
        vm.stopPrank();

        vm.prank(alice);
        nft.transferFrom(alice, bob, 1);

        assertEq(nft.ownerOf(1), bob);
        assertEq(nft.ownerOf(2), alice);
        assertEq(nft.balanceOf(alice), 1);
        assertEq(nft.balanceOf(bob), 1);
    }

    function test_UnauthorizedMintingReverts() public {
        vm.prank(attacker);
        vm.expectRevert(abi.encodeWithSelector(Ownable.OwnableUnauthorizedAccount.selector, attacker));
        nft.mint(attacker);
    }

    function test_MintToZeroAddressReverts() public {
        vm.prank(owner);
        vm.expectRevert(MyNFT.ZeroAddress.selector);
        nft.mint(address(0));
    }

    function test_UnauthorizedTransferReverts() public {
        vm.prank(owner);
        nft.mint(alice);

        vm.prank(attacker);
        vm.expectRevert(abi.encodeWithSelector(IERC721Errors.ERC721InsufficientApproval.selector, attacker, 1));
        nft.transferFrom(alice, bob, 1);
    }

    function test_ApprovedOperatorCanTransferNFT() public {
        vm.prank(owner);
        nft.mint(alice);

        vm.prank(alice);
        nft.approve(bob, 1);

        vm.prank(bob);
        nft.safeTransferFrom(alice, bob, 1);

        assertEq(nft.ownerOf(1), bob);
    }
}
