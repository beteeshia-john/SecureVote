# SecureVote – Blockchain-Based Electronic Voting System

## About the Project

SecureVote is a blockchain-based electronic voting application developed as an academic project. It demonstrates how blockchain technology can be integrated with web development and database management to support voter verification and electronic vote processing.

## Features

- Voter verification using voter ID.
- Voter eligibility checking.
- Candidate selection.
- Duplicate voting prevention through voting-status checks.
- Solidity smart contract integration.
- Ethereum Sepolia Testnet integration.
- MetaMask wallet interaction and transaction confirmation.
- Web-based voting interface.

## Technology Stack

| Component | Technology |
|---|---|
| Frontend | HTML, CSS, JavaScript |
| Backend | Node.js, Express.js |
| Database | MongoDB |
| ODM | Mongoose |
| Smart Contract | Solidity |
| Blockchain | Ethereum Sepolia Testnet |
| Wallet | MetaMask |
| Version Control | Git and GitHub |
| Deployment | Render |

## Project Structure

```text
SecureVote/
├── backend/
├── contracts/
│   └── SecureVote.sol
├── index.html
├── style.css
├── script.js
├── .gitignore
└── README.md
```

## System Architecture

The system consists of the following components:

- **Frontend:** Provides the user interface for voter interaction.
- **Backend:** Handles application requests and voter-related operations.
- **MongoDB:** Stores voter information and voting status.
- **Smart Contract:** Implements blockchain-based voting operations.
- **Ethereum Sepolia:** Provides the blockchain test network.
- **MetaMask:** Provides wallet interaction and transaction confirmation.

## Application Links

- **Frontend:** https://securevote-app.onrender.com


## Project Workflow

1. The voter enters their voter ID.
2. The backend retrieves voter information from MongoDB.
3. The system checks voter eligibility and voting status.
4. The voter selects a candidate.
5. The voting operation is processed through the smart contract.
6. MetaMask provides wallet interaction and transaction confirmation.
7. The application displays the transaction result.

## Project Status

SecureVote is an academic prototype developed to explore the application of blockchain technology in electronic voting. It is not intended for conducting public elections.

## Repository

[SecureVote – GitHub](https://github.com/beteeshia-john/SecureVote)
