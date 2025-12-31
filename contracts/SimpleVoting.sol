// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleVoting {
    struct Proposal {
        string description;
        uint256 yesVotes;
        uint256 noVotes;
        bool isActive;
        mapping(address => bool) hasVoted;
    }

    mapping(uint256 => Proposal) public proposals;
    uint256 public proposalCount;

    event ProposalCreated(uint256 indexed proposalId, string description);
    event Voted(
        uint256 indexed proposalId,
        address indexed voter,
        bool support
    );
    event ProposalClosed(uint256 indexed proposalId);

    // Create new propoasal
    function createProposal(string calldata _description) external {
        proposalCount++;

        Proposal storage p = proposals[proposalCount];
        p.description = _description;
        p.isActive = true;

        emit ProposalCreated(proposalCount, _description);
    }

    // vote on a proposal
    function vote(uint256 _proposalId, bool _support) external {
        Proposal storage p = proposals[_proposalId];

        require(p.isActive, "Proposal closed");
        require(!p.hasVoted[msg.sender], "Already voted");

        p.hasVoted[msg.sender] = true;

        if (_support) {
            p.yesVotes++;
        } else {
            p.noVotes++;
        }

        emit Voted(_proposalId, msg.sender, _support);
    }

    // Close a proposal
    function closeProposal(uint256 _proposalId) external {
        Proposal storage p = proposals[_proposalId];
        require(p.isActive, "Already closed");

        p.isActive = false;
        emit ProposalClosed(_proposalId);
    }

    // Read proposal data
    function getProposal(
        uint256 _proposalId
    )
        external
        view
        returns (
            string memory descrription,
            uint256 yeVotes,
            uint256 noVotes,
            bool isActive
        )
    {
        Proposal storage p = proposals[_proposalId];
        return (p.description, p.yesVotes, p.noVotes, p.isActive);
    }
}
