pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/TwitterClone.sol";

contract TwitterCloneTest is Test {

    TwitterClone public TwitterCloneContract;

    address public constant ALICE = address(0xA11CE);
    address public constant BOB = address(0xB0B);
    address public constant CHARLIE = address(0xC0C);

    function setUp() public {
        vm.prank(ALICE);
        TwitterCloneContract = new TwitterClone();
    }

    function testChangeTweetLength(uint16 newTweetLength) public {
        vm.prank(ALICE);
        TwitterCloneContract.changeTweetLength(newTweetLength);
        assertEq(TwitterCloneContract.maxTweetLength(), newTweetLength);
    }

    function testOnlyOwner(uint16 newTweetLength) public {
        vm.prank(BOB);
        vm.expectRevert("not the owner");
        TwitterCloneContract.changeTweetLength(newTweetLength);
    }

    function testCreateTweet() public {
        string memory tweet = "boom";
        vm.prank(CHARLIE);
        TwitterCloneContract.createTweet(tweet);
        (
        uint256 tweetId,
        address author,
        string memory content,
        uint256 likes,
        uint256 timestamp
    ) = TwitterCloneContract.tweets(CHARLIE, 0);
          assertEq(tweetId, 0);             
          assertEq(author, CHARLIE);        
          assertEq(content, tweet);          
          assertEq(likes, 0);                
          assertTrue(timestamp > 0); 
    }
    function testLikeTweet() public{
        vm.prank(CHARLIE);
        TwitterCloneContract.createTweet("this is a tweet");

        vm.prank(BOB);
        TwitterCloneContract.likeTweet(CHARLIE,0);

         vm.prank(CHARLIE);
        TwitterCloneContract.likeTweet(CHARLIE,0);

        TwitterClone.Tweet memory t= TwitterCloneContract.getTweet(CHARLIE,0);
        assertEq(t.likes,2);
        }

        function testCannotLikeTwice() public {
    vm.prank(CHARLIE);
    TwitterCloneContract.createTweet("tweet");

    vm.prank(BOB);
    TwitterCloneContract.likeTweet(CHARLIE, 0);

    vm.prank(BOB);
    vm.expectRevert("you already liked this tweet");
    TwitterCloneContract.likeTweet(CHARLIE, 0);
}

    
}