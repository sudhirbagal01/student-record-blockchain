# Student Record System Using Blockchain

A smart contract project that stores student records on the Ethereum blockchain so that
they are permanent, tamper-proof, and verifiable by anyone using only the roll number.

**Student:** Bagal Sudhir (Roll No. 102), S.Y. B.Sc. Blockchain Technology,
Savitribai Phule Pune University, Pune

## The Problem

Student records (marksheets, degree certificates) are still kept on paper or in a central
college database. Paper can be lost, damaged, or faked. A central database can be changed
by anyone who has access to it. Employers who want to verify a certificate must contact
the college and wait days or weeks.

## The Solution

- The college admin adds a student record (roll number, name, course, semester, grade)
  through a smart contract.
- Only the admin can add or update records. No outsider can create a fake record.
- Once added, a record cannot be deleted or secretly changed.
- Anyone can verify a record in seconds using only the roll number — no phone call,
  no waiting, no wallet needed for verification.

## Files

| File | What it is |
|---|---|
| `StudentRecord.sol` | The smart contract (Solidity 0.8.20, 71 lines) |
| `frontend/index.html` | The website — add, verify, and update records through MetaMask (single file) |
| `Student_Record_System_Using_Blockchain_Roll_102.pptx` | Presentation — exactly 6 slides, as per college guidelines |
| `Student_Record_System_Project_Report_Roll_102.docx` / `.pdf` | Project report — 14 pages, prescribed format |
| `remix-run-guide.md` | Step-by-step Remix instructions with 9 test cases |
| `architecture.png` | System architecture diagram (Figure 1 in the report) |
| `abi.json` | The contract ABI (for developers) |
| `viva-preparation.md` | Likely viva questions with short answers |

## How to Run the Demo

1. Open [remix.ethereum.org](https://remix.ethereum.org) and create `StudentRecord.sol`.
   Paste the contract code and compile with Solidity **0.8.20**.
2. Deploy on **Sepolia testnet**: Environment → Browser Extension (MetaMask), connect
   MetaMask to Sepolia, press Deploy. Get free Sepolia ETH from a Sepolia faucet.
   (For practice only, Remix VM works with no wallet and no money.)
3. Copy the deployed contract address and paste it into the **Contract Address** box
   in `frontend/index.html`.
4. Open `frontend/index.html` in a browser (or run `python3 -m http.server` in the
   `frontend` folder and open `http://localhost:8000`).
5. Connect MetaMask (Sepolia network), add a student, then verify the record by
   roll number.

## Demo Script (for the presentation)

1. Show the website. Connect MetaMask.
2. Verify a record that is already on Sepolia: enter roll **102** — Sudhir, B.Sc.
   Blockchain Technology, Sem 3, Grade A appears. (On Sepolia the grade is A;
   A+ was only on the local Ganache run.)
3. Verify roll **1002** — the second record, added from this frontend.
   There is no roll 103 on-chain; do not verify 103.
4. Verify roll 999 — "No record found" appears.
5. Optional live step: update the grade of roll 102 to A+ and verify again.
   (Reads in steps 2–4 are free and instant; only step 5 needs a MetaMask
   confirmation and a few seconds for the transaction.)
6. Show the contract code in Remix and explain `onlyAdmin` and the `StudentAdded` event.

## Test Cases

9 test cases, all passing on Remix VM — see `remix-run-guide.md` and Table 4 of the report.
Key checks: duplicate roll numbers are rejected, non-admin writes are rejected, and
unknown roll numbers return "not found".

## Tech Used

Ethereum (Sepolia testnet) · Solidity 0.8.20 · Remix IDE · HTML/CSS/JavaScript ·
ethers.js v6 · MetaMask · GitHub
