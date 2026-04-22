// SPDX-License-Identifier: GPL-2.0-or-later
pragma solidity ^0.8.20;

contract TwitterClone{

    struct Tweet{
        uint tweetId;
        address author;
        string content;
        uint likes;
        uint timestamp;

    }

    address public owner;
    uint16 public maxTweetLength;
    mapping (address => mapping (uint =>Tweet)) public tweets;
    mapping (address => uint) tweetCount;
    mapping (address => mapping (uint => mapping (address =>bool))) likedBy;
    mapping (address => uint) likesForAuthor;

    modifier onlyOwner() {
        require(owner == msg.sender, "not the owner");
        _;
    }

    constructor (){
        owner = msg.sender;
        maxTweetLength = 280;
    }

    function changeTweetLength (uint16 newTweetLength) public onlyOwner{
        maxTweetLength = newTweetLength;
    }

    function createTweet (string memory _tweet) public {
        require(bytes(_tweet).length <= maxTweetLength, "get a job! tweet too long");

        Tweet memory newTweet = Tweet ({
            tweetId : tweetCount[msg.sender],
            author: msg.sender,
            content: _tweet,
            likes: 0,
            timestamp: block.timestamp
        });
        tweets[ msg.sender][newTweet.tweetId] = newTweet;
        tweetCount[msg.sender]++;
    }

        function likeTweet (address author, uint tweetId) external{
            require (tweets[author][tweetId].author != address (0), "Tweet does not exist");
            require (likedBy[author][tweetId][msg.sender] == false, "you already liked this tweet");

            tweets[author][tweetId].likes ++;
            likesForAuthor[author]++;
            likedBy[author][tweetId][msg.sender] = true;

        }


        function unlikeTweet(address author, uint tweetId) external{
            require (tweets[author][tweetId].author != address (0), "Tweet does not exist");
            require (likedBy[author][tweetId][msg.sender] == true, "you did not like this tweet");

            tweets[author][tweetId].likes --;
            likesForAuthor[author]--;
            likedBy[author][tweetId][msg.sender] = false;
        }

        function getTweet(address author, uint tweetId) public view returns (Tweet memory){
            return tweets [author][tweetId];
        }

        function getTotalLikes (address author) public view returns (uint){
            return likesForAuthor [author];
        }
}
    
