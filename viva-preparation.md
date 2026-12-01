# Viva Preparation — Student Record System

Short answers in simple English. Learn the idea, not the words by heart — the examiner
can tell when an answer is memorised without understanding.

## 1. What is a smart contract?
A smart contract is a program stored on the blockchain. It runs automatically when its
rules are met, and nobody can change it after deployment. In this project, the smart
contract stores and checks student records.

## 2. Why did you use blockchain for student records?
Paper records can be lost or faked, and a central database can be changed by anyone with
access. On a blockchain, a record cannot be changed or deleted after it is written, and
anyone can verify it in seconds using only the roll number.

## 3. Explain your contract in one minute.
The contract is named StudentRecord. It has a struct called Student with six fields:
roll number, name, course, semester, grade, and exists. Records are kept in a mapping
from roll number to Student. There are four main functions: addStudent, getStudent,
updateGrade, and verifyStudent. Only the admin can add or update records.

## 4. What is a struct?
A struct groups different types of data into one unit. Here, one Student struct holds
all the details of one student together.

## 5. What is a mapping?
A mapping is like a dictionary: it connects a key to a value. Here, the roll number is
the key and the Student record is the value, so any record can be found directly by its
roll number.

## 6. What does onlyAdmin do?
onlyAdmin is a modifier. It checks that msg.sender — the account calling the function —
is the admin. If anyone else tries to add or update a record, the transaction fails with
"Only admin can do this".

## 7. What is an event, and why did you use two events?
An event writes a permanent log on the blockchain. StudentAdded is emitted when a record
is added, and StudentUpdated when a grade changes. Anyone can read these logs later and
see the full history of a record.

## 8. What happens if you add the same roll number twice?
The contract checks `students[_rollNo].exists`. If it is already true, the transaction
fails with the message "Student already exists". This stops duplicate records.

## 9. What is the difference between getStudent and verifyStudent?
getStudent returns the full record — name, course, semester, grade. verifyStudent only
returns true or false: whether a record exists for that roll number. Both are free to
call because they only read data.

## 10. What is Remix VM and what is Sepolia?
Remix VM is a test blockchain inside the browser. It needs no wallet and no money, so it
is good for practice and testing. Sepolia is a public Ethereum test network. It needs
MetaMask and free test ETH from a faucet, and it behaves like the real Ethereum network.

## 11. What is the role of MetaMask and ethers.js?
MetaMask is the wallet that holds the admin's account and signs transactions. ethers.js
is the JavaScript library that connects the website to the smart contract, so the website
can call functions like addStudent and getStudent.

## 12. What is gas?
Gas is the fee paid to run a transaction on Ethereum. On Sepolia, gas is paid in test ETH,
which is free from a faucet. Reading data (getStudent, verifyStudent) costs no gas.

## 13. What are the limitations of your project?
First, names and grades are visible to everyone on the blockchain — in real use, only a
hash of private data should be stored. Second, if the admin loses the private key, no new
records can be added. Third, this version is demonstrated on a test network, not mainnet.

## 14. What is the future scope?
Store only a hash of private data on-chain for privacy, add separate roles for college,
university, and employer, deploy on mainnet, and print a QR code on each certificate
that links directly to the on-chain record.

## 15. Did you copy this project from the internet?
No. The contract was written for this project. The idea is a standard student-record
use case, but the code, the frontend, the report, and the presentation are original work.

## What I actually did on 30 Nov 2026 (Ganache — say this in your own words)
I did not only run the guide's example data (Aarav 101 / Meera 102). On my own
laptop I started Ganache Quickstart (10 accounts, 100 ETH each,
RPC http://127.0.0.1:7545), compiled StudentRecord.sol with Solidity 0.8.20,
and deployed it through Remix's External HTTP Provider to
0x2611BEFCdAE8571b861ca0CA05814C716092d. I added my own record — roll 102,
Sudhir — checked it with getStudent(102), verifyStudent(102) gave true,
and updateGrade(102, "A+") worked. The duplicate addStudent(102) failed,
as it should, and adding from the second account (0xB9E7...) also failed,
because only the admin can add. studentCount was 1.
One fix I found myself: deploy first failed on gas estimation because the
compiler's EVM version was "osaka" and Ganache v2.7.1 only supports up to
MERGE — changing the EVM version to "paris" and recompiling fixed it.
Sepolia deploy is DONE (1 Dec 2026, about 01:11 IST) — I can claim it. I deployed
via Remix 'Browser Extension' (MetaMask) to
0xf140218B4F90bdF3FAF5086cf025AF82Fe3e4fF9, with 0.05 Sepolia ETH from the
Google Cloud faucet (0.038 ETH left after deploy gas). On Sepolia there are
two records: roll 102 (added from Remix) and roll 1002 (added from my own
frontend — I typed 1002, not 103, so there is NO roll 103 on-chain; if asked
to verify, use 1002). studentCount = 2. I verified it myself on Sepolia
Etherscan Read Contract (with the custom ABI): getStudent(102) returns 102,
Sudhir, B.Sc Blockchain, 3, A. The full frontend demo — Load, Connect,
Add Student — works end-to-end on Sepolia (confirmed 03:25 IST, 1 Dec).
Note: on Etherscan my frontend transactions show as 'Redeem Delegations',
not 'Add Student', because my Google-login smart wallet wraps the calls —
but the transaction Logs show StudentAdded / StudentUpdated, which is the
real proof.
