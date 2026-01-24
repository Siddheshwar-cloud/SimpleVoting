# Simple Voting Smart Contract

<div align="center">
  <a href="https://docs.soliditylang.org/en/v0.8.20/"><img src="https://img.shields.io/badge/Solidity-0.8.20-363636?style=for-the-badge&logo=solidity" alt="Solidity"></a>
  <a href="https://hardhat.org/"><img src="https://img.shields.io/badge/Hardhat-Framework-yellow?style=for-the-badge&logo=hardhat" alt="Hardhat"></a>
  <a href="https://opensource.org/licenses/MIT"><img src="https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge" alt="License"></a>
  <a href="https://hardhat.org/hardhat-network/docs"><img src="https://img.shields.io/badge/Network-Local-green?style=for-the-badge" alt="Network"></a>
  <a href="https://en.wikipedia.org/wiki/Voting"><img src="https://img.shields.io/badge/Pattern-Voting-red?style=for-the-badge" alt="Pattern"></a>
  <a href="https://ethereum.org/"><img src="https://img.shields.io/badge/Ethereum-Blockchain-627EEA?style=for-the-badge&logo=ethereum" alt="Ethereum"></a>
</div>

<div align="center"> 
  <h3>A transparent on-chain voting system for decentralized decision-making</h3>
  <p>Create proposals, vote democratically, and track results immutably on blockchain</p>
  
  <br> 
  
  <a href="#overview">Overview</a> •
  <a href="#features">Features</a> •
  <a href="#getting-started">Getting Started</a> •
  <a href="#deployment">Deployment</a> •
  <a href="#usage-examples">Usage</a> •
  <a href="#workflow">Workflow</a> •
  <a href="#author">Author</a>
  
  <br><br>
  
  <img src="https://img.shields.io/github/last-commit/Siddheshwar-cloud/simple-voting?style=flat-square" alt="Last Commit">
  <img src="https://img.shields.io/github/languages/code-size/Siddheshwar-cloud/simple-voting?style=flat-square" alt="Code Size">
  <img src="https://img.shields.io/github/languages/top/Siddheshwar-cloud/simple-voting?style=flat-square" alt="Top Language">
</div>

---

## Table of Contents

- [Overview](#overview)
- [Features](#features)
- [How Voting Works](#how-voting-works)
- [Architecture](#architecture)
- [Workflow](#workflow)
- [Getting Started](#getting-started)
- [Contract Details](#contract-details)
- [Deployment](#deployment)
- [Usage Examples](#usage-examples)
- [Security Features](#security-features)
- [Use Cases](#use-cases)
- [Author](#author)

---

## Overview

The Simple Voting Smart Contract enables transparent, tamper-proof voting on blockchain. Anyone can create proposals, all addresses can vote once per proposal, and results are permanently recorded on-chain. Perfect for DAOs, community decisions, and democratic governance.

### Key Highlights

- **Open Proposal Creation**: Anyone can create proposals
- **One Vote Per Address**: Prevents double voting
- **Yes/No Voting**: Simple binary decision system
- **Transparent Results**: All votes publicly visible
- **Proposal Management**: Active/closed status tracking
- **Event-Driven**: Complete audit trail

---

## Features

| Feature | Description |
|---------|-------------|
| **Unlimited Proposals** | Create as many proposals as needed |
| **Democratic Voting** | One address = one vote per proposal |
| **Vote Tracking** | Prevents double voting attempts |
| **Active Status** | Control when voting ends |
| **Result Transparency** | Public yes/no vote counts |
| **Immutable Records** | Votes permanently stored on-chain |
| **Event Logging** | Track all proposals and votes |

---

## How Voting Works

### Voting Process Flow

<div align="center">

```mermaid
graph LR
    A[Create Proposal] --> B[Voting Open]
    B --> C[Users Vote Yes/No]
    C --> D[Track Results]
    D --> E[Close Proposal]
    E --> F[Final Results]
    
    style A fill:#4CAF50
    style C fill:#2196F3
    style F fill:#FF9800
```

</div>

### Voting Lifecycle

<div align="center">

```mermaid
stateDiagram-v2
    [*] --> Created: createProposal()
    Created --> Active: isActive = true
    Active --> Voting: vote()
    Voting --> Voting: More votes
    Voting --> Closed: closeProposal()
    Closed --> [*]
    
    note right of Active
        Anyone can vote
        One vote per address
    end note
    
    note right of Closed
        Voting stopped
        Results finalized
    end note
```

</div>

---

## Architecture

<div align="center">

```mermaid
graph TB
    A[SimpleVoting Contract] --> B[State Variables]
    B --> C[proposals mapping]
    B --> D[proposalCount]
    
    A --> E[Proposal Struct]
    E --> F[description]
    E --> G[yesVotes]
    E --> H[noVotes]
    E --> I[isActive]
    E --> J[hasVoted mapping]
    
    A --> K[Functions]
    K --> L[createProposal]
    K --> M[vote]
    K --> N[closeProposal]
    K --> O[getProposal]
    
    A --> P[Events]
    P --> Q[ProposalCreated]
    P --> R[Voted]
    P --> S[ProposalClosed]
    
    style A fill:#4CAF50
    style E fill:#FF9800
    style K fill:#2196F3
```

</div>

### Contract Structure

```
SimpleVoting
├── State Variables
│   ├── proposals (mapping: uint256 => Proposal)
│   └── proposalCount (uint256)
├── Proposal Struct
│   ├── description (string)
│   ├── yesVotes (uint256)
│   ├── noVotes (uint256)
│   ├── isActive (bool)
│   └── hasVoted (mapping: address => bool)
├── Functions
│   ├── createProposal(string)
│   ├── vote(uint256, bool)
│   ├── closeProposal(uint256)
│   └── getProposal(uint256) view
└── Events
    ├── ProposalCreated(uint256, string)
    ├── Voted(uint256, address, bool)
    └── ProposalClosed(uint256)
```

---

## Workflow

### Proposal Creation Flow

<div align="center">

```mermaid
sequenceDiagram
    participant User
    participant Contract
    participant Blockchain
    
    User->>Contract: createProposal(description)
    Contract->>Contract: proposalCount++
    Contract->>Blockchain: Store proposal data
    Contract->>Blockchain: Set isActive = true
    Contract->>Blockchain: Emit ProposalCreated
    Contract-->>User: Proposal ID returned
```

</div>

### Voting Flow

<div align="center">

```mermaid
sequenceDiagram
    participant Voter
    participant Contract
    participant Storage
    
    Voter->>Contract: vote(proposalId, support)
    Contract->>Contract: Check isActive
    Contract->>Contract: Check hasVoted[voter]
    
    alt Already Voted
        Contract-->>Voter: Revert: "Already voted"
    else First Vote
        Contract->>Storage: hasVoted[voter] = true
        
        alt Vote Yes
            Contract->>Storage: yesVotes++
        else Vote No
            Contract->>Storage: noVotes++
        end
        
        Contract->>Contract: Emit Voted event
        Contract-->>Voter: Vote recorded
    end
```

</div>

### Complete Voting Cycle

<div align="center">

```mermaid
flowchart TD
    Start([Anyone Creates Proposal]) --> A[Proposal Active]
    A --> B{Users Vote}
    B -->|Vote Yes| C[yesVotes++]
    B -->|Vote No| D[noVotes++]
    C --> E[Check More Voters?]
    D --> E
    E -->|More Votes| B
    E -->|Done| F[Close Proposal]
    F --> G[Results Finalized]
    G --> End([Immutable Results])
    
    style A fill:#4CAF50
    style C fill:#2196F3
    style D fill:#F44336
    style G fill:#FF9800
```

</div>

---

## Getting Started

### Prerequisites

- Node.js v16+
- npm or yarn
- Git
- Hardhat

### Installation

```bash
# Clone repository
git clone https://github.com/Siddheshwar-cloud/simple-voting.git
cd simple-voting

# Install dependencies
npm install
```

### Project Structure

```
simple-voting/
├── contracts/
│   └── SimpleVoting.sol
├── scripts/
│   └── deploy.js
├── hardhat.config.js
└── README.md
```

---

## Contract Details

### State Variables

```solidity
mapping(uint256 => Proposal) public proposals;  // All proposals
uint256 public proposalCount;                   // Total proposals created
```

### Proposal Struct

```solidity
struct Proposal {
    string description;                    // What's being voted on
    uint256 yesVotes;                     // Count of yes votes
    uint256 noVotes;                      // Count of no votes
    bool isActive;                        // Can still vote?
    mapping(address => bool) hasVoted;    // Prevent double voting
}
```

### Events

```solidity
event ProposalCreated(uint256 indexed proposalId, string description);
event Voted(uint256 indexed proposalId, address indexed voter, bool support);
event ProposalClosed(uint256 indexed proposalId);
```

---

## Functions

### createProposal()

```solidity
function createProposal(string calldata _description) external
```

Creates a new proposal. Anyone can call this.

**Parameters:**
- `_description`: What the proposal is about

**Effects:**
- Increments `proposalCount`
- Stores new proposal
- Sets `isActive = true`
- Emits `ProposalCreated` event

**Example:**
```javascript
await voting.createProposal("Should we upgrade the protocol?");
```

---

### vote()

```solidity
function vote(uint256 _proposalId, bool _support) external
```

Cast a vote on an active proposal.

**Parameters:**
- `_proposalId`: ID of proposal to vote on
- `_support`: `true` for yes, `false` for no

**Requirements:**
- Proposal must be active
- Caller hasn't voted yet

**Effects:**
- Marks caller as voted
- Increments yes or no votes
- Emits `Voted` event

**Example:**
```javascript
await voting.vote(1, true);  // Vote yes on proposal 1
```

---

### closeProposal()

```solidity
function closeProposal(uint256 _proposalId) external
```

Closes a proposal to stop voting.

**Parameters:**
- `_proposalId`: ID of proposal to close

**Requirements:**
- Proposal must be active

**Effects:**
- Sets `isActive = false`
- Emits `ProposalClosed` event

**Example:**
```javascript
await voting.closeProposal(1);
```

---

### getProposal()

```solidity
function getProposal(uint256 _proposalId) external view returns (
    string memory description,
    uint256 yesVotes,
    uint256 noVotes,
    bool isActive
)
```

Returns proposal details.

**Parameters:**
- `_proposalId`: ID of proposal

**Returns:**
- Description of proposal
- Yes vote count
- No vote count
- Active status

**Example:**
```javascript
const [desc, yes, no, active] = await voting.getProposal(1);
```

---

## Deployment

### Local Network

```bash
# Terminal 1: Start node
npx hardhat node

# Terminal 2: Deploy
npx hardhat run scripts/deploy.js --network localhost
```

### Deployment Output

```
SimpleVoting deployed to: 0x5FbDB2315678afecb367f032d93F642f64180aa3
```

---

## Usage Examples

### Complete Voting Example

```javascript
const { ethers } = require("hardhat");

async function main() {
  // Deploy
  const Voting = await ethers.getContractFactory("SimpleVoting");
  const voting = await Voting.deploy();
  await voting.waitForDeployment();
  
  console.log("Voting deployed:", await voting.getAddress());
  
  // Create proposal
  const createTx = await voting.createProposal(
    "Should we implement feature X?"
  );
  await createTx.wait();
  console.log("Proposal created");
  
  // Get signers
  const [owner, voter1, voter2, voter3] = await ethers.getSigners();
  
  // Multiple users vote
  await voting.connect(owner).vote(1, true);
  console.log("Owner voted YES");
  
  await voting.connect(voter1).vote(1, true);
  console.log("Voter1 voted YES");
  
  await voting.connect(voter2).vote(1, false);
  console.log("Voter2 voted NO");
  
  await voting.connect(voter3).vote(1, true);
  console.log("Voter3 voted YES");
  
  // Check results
  const [desc, yes, no, active] = await voting.getProposal(1);
  console.log("\n=== Proposal Results ===");
  console.log("Description:", desc);
  console.log("Yes Votes:", yes.toString());
  console.log("No Votes:", no.toString());
  console.log("Active:", active);
  console.log("Result:", yes > no ? "PASSED" : "FAILED");
  
  // Close proposal
  await voting.closeProposal(1);
  console.log("\nProposal closed");
}

main();
```

---

### Multiple Proposals Example

```javascript
async function multipleProposals() {
  const Voting = await ethers.getContractFactory("SimpleVoting");
  const voting = await Voting.deploy();
  await voting.waitForDeployment();
  
  // Create multiple proposals
  const proposals = [
    "Increase community fund by 10%",
    "Add new feature: NFT marketplace",
    "Change governance voting period to 7 days"
  ];
  
  for (const prop of proposals) {
    await voting.createProposal(prop);
    console.log("Created:", prop);
  }
  
  // Check total proposals
  const count = await voting.proposalCount();
  console.log("\nTotal proposals:", count.toString());
  
  // Vote on each
  const [owner, voter1] = await ethers.getSigners();
  
  await voting.connect(owner).vote(1, true);
  await voting.connect(owner).vote(2, false);
  await voting.connect(owner).vote(3, true);
  
  await voting.connect(voter1).vote(1, true);
  await voting.connect(voter1).vote(2, true);
  await voting.connect(voter1).vote(3, false);
  
  // Display all results
  console.log("\n=== All Proposals ===");
  for (let i = 1; i <= count; i++) {
    const [desc, yes, no, active] = await voting.getProposal(i);
    console.log(`\nProposal ${i}:`);
    console.log("  Description:", desc);
    console.log("  Yes:", yes.toString(), "| No:", no.toString());
    console.log("  Status:", active ? "ACTIVE" : "CLOSED");
  }
}

multipleProposals();
```

---

### Event Monitoring Example

```javascript
async function monitorVoting() {
  const voting = await ethers.getContractAt(
    "SimpleVoting",
    "YOUR_CONTRACT_ADDRESS"
  );
  
  // Listen for new proposals
  voting.on("ProposalCreated", (proposalId, description) => {
    console.log("\n🆕 New Proposal!");
    console.log("ID:", proposalId.toString());
    console.log("Description:", description);
  });
  
  // Listen for votes
  voting.on("Voted", (proposalId, voter, support) => {
    console.log("\n🗳️  New Vote!");
    console.log("Proposal:", proposalId.toString());
    console.log("Voter:", voter);
    console.log("Vote:", support ? "YES ✅" : "NO ❌");
  });
  
  // Listen for closed proposals
  voting.on("ProposalClosed", (proposalId) => {
    console.log("\n🔒 Proposal Closed!");
    console.log("ID:", proposalId.toString());
  });
  
  console.log("Monitoring events... Press Ctrl+C to stop");
}

monitorVoting();
```

---

### Vote Analytics Example

```javascript
async function analyzeProposal(proposalId) {
  const voting = await ethers.getContractAt(
    "SimpleVoting",
    "YOUR_CONTRACT_ADDRESS"
  );
  
  const [desc, yes, no, active] = await voting.getProposal(proposalId);
  
  const totalVotes = Number(yes) + Number(no);
  const yesPercent = totalVotes > 0 
    ? ((Number(yes) / totalVotes) * 100).toFixed(2)
    : 0;
  const noPercent = totalVotes > 0
    ? ((Number(no) / totalVotes) * 100).toFixed(2)
    : 0;
  
  console.log("\n=== Proposal Analysis ===");
  console.log("Proposal ID:", proposalId);
  console.log("Description:", desc);
  console.log("\nVote Breakdown:");
  console.log("  Yes:", yes.toString(), `(${yesPercent}%)`);
  console.log("  No:", no.toString(), `(${noPercent}%)`);
  console.log("  Total Votes:", totalVotes);
  console.log("\nStatus:", active ? "🟢 ACTIVE" : "🔴 CLOSED");
  
  if (totalVotes > 0) {
    console.log("\nResult:", yes > no ? "✅ PASSED" : "❌ FAILED");
    console.log("Margin:", Math.abs(Number(yes) - Number(no)), "votes");
  }
}

analyzeProposal(1);
```

---

## Security Features

### Double Voting Prevention

```solidity
mapping(address => bool) hasVoted;
require(!p.hasVoted[msg.sender], "Already voted");
p.hasVoted[msg.sender] = true;
```

**Protection:**
- Each address can vote only once per proposal
- Attempts to vote again will revert
- Prevents vote manipulation

---

### Proposal Status Control

```solidity
require(p.isActive, "Proposal closed");
```

**Protection:**
- Voting only allowed on active proposals
- Closed proposals cannot receive new votes
- Results finalized after closing

---

### Data Integrity

<div align="center">

| Feature | Protection |
|---------|------------|
| **Immutable Votes** | Once cast, votes cannot be changed |
| **Public Results** | All vote counts visible to everyone |
| **Event Logging** | Complete audit trail of all actions |
| **On-Chain Storage** | Tamper-proof blockchain storage |

</div>

---

## Use Cases

### 1. DAO Governance

**Scenario:** Decentralized organization makes decisions

**Usage:**
- Create proposals for protocol changes
- Members vote on proposals
- Execute based on voting results
- Transparent decision-making process

---

### 2. Community Polls

**Scenario:** Community feedback on features

**Usage:**
- Poll members on new features
- Gauge community sentiment
- Make data-driven decisions
- Public voting results

---

### 3. Project Funding

**Scenario:** Decide which projects to fund

**Usage:**
- Submit project proposals
- Community votes on favorites
- Allocate funds based on votes
- Transparent fund distribution

---

### 4. Content Moderation

**Scenario:** Community-driven moderation

**Usage:**
- Flag questionable content
- Vote on removal/keeping
- Democratic moderation
- Appeal system via new votes

---

### 5. Feature Prioritization

**Scenario:** Prioritize development roadmap

**Usage:**
- List potential features
- Users vote on priorities
- Build what community wants
- Transparent product decisions

---

## Voting Patterns Comparison

<div align="center">

```mermaid
graph TB
    subgraph "Traditional Voting"
        A1[Centralized Authority]
        A1 --> B1[Manual Counting]
        B1 --> C1[Trust Required]
        C1 --> D1[Results Published]
    end
    
    subgraph "Smart Contract Voting"
        A2[Open Participation]
        A2 --> B2[Automatic Counting]
        B2 --> C2[Trustless System]
        C2 --> D2[Real-time Results]
    end
    
    style A1 fill:#F44336
    style A2 fill:#4CAF50
```

</div>

| Aspect | Traditional | Smart Contract |
|--------|-------------|----------------|
| **Transparency** | Limited | Complete |
| **Trust** | Required | Trustless |
| **Speed** | Slow | Instant |
| **Cost** | High | Gas fees only |
| **Accessibility** | Restricted | Global |
| **Manipulation** | Possible | Prevented |

---

## Best Practices

### For Proposal Creators

- Write clear, concise descriptions
- Define success criteria beforehand
- Set reasonable voting periods
- Close proposals when done

### For Voters

- Read proposals carefully
- Vote based on merit
- Participate actively
- Respect majority decisions

### For Developers

- Monitor gas costs for large proposals
- Consider vote weighting (future enhancement)
- Implement access controls if needed
- Add time limits for proposals

---

## Potential Enhancements

1. **Weighted Voting**: Vote power based on token holdings
2. **Time Limits**: Automatic proposal closing after deadline
3. **Quorum Requirements**: Minimum votes needed
4. **Delegation**: Vote on behalf of others
5. **Multiple Choice**: Beyond yes/no options
6. **Vote Changing**: Allow users to change votes
7. **Access Control**: Restrict who can create proposals
8. **Proposal Categories**: Organize by topic

---

## Troubleshooting

**"Proposal closed"**
- Proposal has been closed
- Cannot vote on closed proposals
- Create new proposal or find active one

**"Already voted"**
- Your address already voted on this proposal
- One vote per address per proposal
- Cannot change vote once cast

**Proposal ID doesn't exist**
- Check proposal count
- Use valid proposal ID (1 to proposalCount)

---

## FAQ

**Q: Can I change my vote?**
A: No, votes are final once cast.

**Q: How many proposals can exist?**
A: Unlimited. Counter increments indefinitely.

**Q: Who can create proposals?**
A: Anyone can create proposals.

**Q: Who can close proposals?**
A: Anyone can close any proposal (consider adding access control).

**Q: Are votes anonymous?**
A: No, all votes linked to wallet addresses (public).

**Q: Can I vote on multiple proposals?**
A: Yes, one vote per proposal.

---

## Technology Stack

| Technology | Version | Purpose |
|------------|---------|---------|
| Solidity | ^0.8.20 | Contract language |
| Hardhat | Latest | Development |
| Ethers.js | v6 | Interactions |
| Node.js | v16+ | Runtime |

---

## Author

<div align="center">
  
  <img src="https://img.shields.io/badge/Crafted%20with-❤️-red?style=for-the-badge" alt="Made with Love">
  <img src="https://img.shields.io/badge/Built%20by-Sidheshwar%20Yengudle-blue?style=for-the-badge" alt="Author">
  
</div>

<br>

<div align="center">
  <img src="https://readme-typing-svg.demolab.com?font=Fira+Code&weight=600&size=28&pause=1000&color=2E9EF7&center=true&vCenter=true&width=600&lines=Blockchain+Developer;Smart+Contract+Engineer;Web3+Enthusiast;DAO+Governance+Expert" alt="Typing SVG" />
</div>

<br>

<table align="center">
  <tr>
    <td align="center" width="200">
      <img src="https://img.icons8.com/fluency/96/000000/github.png" width="50" alt="GitHub"/>
      <br><strong>GitHub</strong>
      <br><a href="https://github.com/Siddheshwar-cloud">@Siddheshwar-cloud</a>
    </td>
    <td align="center" width="200">
      <img src="https://img.icons8.com/fluency/96/000000/linkedin.png" width="50" alt="LinkedIn"/>
      <br><strong>LinkedIn</strong>
      <br><a href="https://www.linkedin.com/in/sidheshwar-yengudle-113882241/">Connect</a>
    </td>
    <td align="center" width="200">
      <img src="https://img.icons8.com/fluency/96/000000/twitter.png" width="50" alt="Twitter"/>
      <br><strong>Twitter</strong>
      <br><a href="https://x.com/SYangudale">@SYangudale</a>
    </td>
  </tr>
</table>

<div align="center">
  
  <br>
  
  [![GitHub](https://img.shields.io/badge/GitHub-Siddheshwar--cloud-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/Siddheshwar-cloud)
  [![LinkedIn](https://img.shields.io/badge/LinkedIn-Sidheshwar%20Yengudle-0077B5?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/sidheshwar-yengudle-113882241/)
  [![Twitter](https://img.shields.io/badge/Twitter-@SYangudale-1DA1F2?style=for-the-badge&logo=twitter&logoColor=white)](https://x.com/SYangudale)

</div>

<br>

<div align="center">

### Skills & Expertise

<img src="https://skillicons.dev/icons?i=solidity,ethereum,nodejs,javascript,typescript,git,github,vscode&theme=dark" alt="Skills"/>

</div>

---

## Show Your Support

<div align="center">
  
[![GitHub Star](https://img.shields.io/github/stars/Siddheshwar-cloud/simple-voting?style=social)](https://github.com/Siddheshwar-cloud/simple-voting)

<a href="https://github.com/Siddheshwar-cloud/simple-voting/stargazers">
  <img src="https://img.shields.io/badge/⭐_Star_This_Repository-100000?style=for-the-badge&logo=github&logoColor=white" alt="Star">
</a>

**Your star helps others discover transparent voting systems!**

</div>

### Repository Links

<div align="center">

[![View](https://img.shields.io/badge/View-Repository-black?style=for-the-badge&logo=github)](https://github.com/Siddheshwar-cloud/simple-voting)
[![Fork](https://img.shields.io/badge/Fork-Repository-green?style=for-the-badge&logo=github)](https://github.com/Siddheshwar-cloud/simple-voting/fork)
[![Issues](https://img.shields.io/badge/Report-Issues-red?style=for-the-badge&logo=github)](https://github.com/Siddheshwar-cloud/simple-voting/issues)
[![PRs](https://img.shields.io/badge/Submit-PR-orange?style=for-the-badge&logo=github)](https://github.com/Siddheshwar-cloud/simple-voting/pulls)

</div>

---

## Contributing

Contributions welcome! Ideas for enhancements:

- Add weighted voting by token holdings
- Implement time-based proposal expiry
- Add quorum requirements
- Create vote delegation system
- Multi-choice voting options

---

## License

MIT License - see [LICENSE](LICENSE) file

```
Copyright (c) 2025 Sidheshwar Yengudle
```

---

<div align="center">
  <p>Made with dedication to decentralized governance</p>
  <p>Deployed on Local Hardhat Network</p>
  
  <br>
  
  <img src="https://img.shields.io/badge/🗳️-Democratic-4CAF50?style=for-the-badge" alt="Democratic">
  <img src="https://img.shields.io/badge/🔍-Transparent-2196F3?style=for-the-badge" alt="Transparent">
  <img src="https://img.shields.io/badge/🔒-Tamper--Proof-FF9800?style=for-the-badge" alt="Secure">
  
  <br><br>
  
  **Transparent Voting, Democratic Decisions!**
  
  <br>
  
  <a href="https://github.com/Siddheshwar-cloud/simple-voting">
    <img src="https://img.shields.io/badge/⬆️_Back_to_Top-100000?style=for-the-badge&logo=github&logoColor=white" alt="Back to Top">
  </a>
  
  <br><br>
  
  Made with ❤️ and ☕ by Sidheshwar Yengudle © 2025
  
  <br><br>
  
  <a href="https://github.com/Siddheshwar-cloud">
    <img src="https://img.shields.io/badge/More_Projects-Explore-blue?style=for-the-badge&logo=github" alt="More Projects">
  </a>
  
</div>
