// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SecureVote {

    address public authorizedSigner;

    uint256 public candidateACount;
    uint256 public candidateBCount;
    uint256 public candidateCCount;

    // Each verified voter ID can vote only once
    mapping(bytes32 => bool) public hasVoted;

    event VoteCast(
        bytes32 indexed voterIdHash,
        uint256 candidateId
    );

    constructor(address _authorizedSigner) {
        authorizedSigner = _authorizedSigner;
    }

    function vote(
        bytes32 voterIdHash,
        uint256 candidateId,
        bytes memory signature
    ) public {

        // Prevent the same voter ID from voting twice
        require(
            !hasVoted[voterIdHash],
            "This voter has already voted"
        );

        // Only candidates 1, 2 and 3 are allowed
        require(
            candidateId >= 1 && candidateId <= 3,
            "Invalid candidate"
        );

        // Create the message that the backend signed
        bytes32 messageHash = keccak256(
            abi.encodePacked(
                voterIdHash,
                candidateId,
                address(this),
                block.chainid
            )
        );

        // Ethereum signed-message format
        bytes32 ethSignedMessageHash = keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n32",
                messageHash
            )
        );

        // Recover the address that created the signature
        address recoveredSigner = recoverSigner(
            ethSignedMessageHash,
            signature
        );

        // Make sure it was our SecureVote backend
        require(
            recoveredSigner == authorizedSigner,
            "Invalid authorization"
        );

        // Mark this voter as having voted
        hasVoted[voterIdHash] = true;

        // Record the vote
        if (candidateId == 1) {
            candidateACount++;
        } else if (candidateId == 2) {
            candidateBCount++;
        } else {
            candidateCCount++;
        }

        emit VoteCast(voterIdHash, candidateId);
    }

    function getResults()
        public
        view
        returns (
            uint256 candidateA,
            uint256 candidateB,
            uint256 candidateC
        )
    {
        return (
            candidateACount,
            candidateBCount,
            candidateCCount
        );
    }

    function recoverSigner(
        bytes32 ethSignedMessageHash,
        bytes memory signature
    )
        internal
        pure
        returns (address)
    {
        require(
            signature.length == 65,
            "Invalid signature length"
        );

        bytes32 r;
        bytes32 s;
        uint8 v;

        assembly {
            r := mload(add(signature, 32))
            s := mload(add(signature, 64))
            v := byte(0, mload(add(signature, 96)))
        }

        return ecrecover(
            ethSignedMessageHash,
            v,
            r,
            s
        );
    }
}