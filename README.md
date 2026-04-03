# 🎓 Academic Certificate Verification System

Build a blockchain-powered system to issue, verify, and manage academic certificates securely on a decentralized ledger.

## 📝 Project Overview
This project solves the problem of certificate forgery by storing only the **SHA-256 hash** of a certificate on the blockchain. Instead of storing sensitive student data directly, the hash acts as a tamper-proof digital fingerprint.

### 🏢 Key Roles & Organizations
- **Org1 (University)**: Responsible for issuing certificates to students.
- **Org2 (Companies)**: Verification authority that validates a certificate's integrity and status.
- **Org3 (Students)**: Can query their own certificates without the ability to modify them.

---

## 🛠️ Requirements & Features
### 1. Smart Contract Strategy
- **Pracy-First**: Stores the certificate hash instead of full certificate data.
- **Immutable Status**: Once issued, the record is permanent; updates are only permitted for revocation.

### 2. Core Functions
- **`IssueCertificate`**: University captures the student's data, generates a hash, and records it on the ledger as "valid".
- **`VerifyCertificate`**: Companies provide the original certificate data, and the system compares its hash with the one on the ledger.
- **`RevokeCertificate`**: University can mark a certificate as "revoked", rendering it invalid for future verification.

---

## 🚀 Execution Guide

### ✅ Expected Outputs
1. **University issues hash successfully**: Confirms the certificate record is stored.
2. **Students can query certificates**: Enables students to view their digital credentials.
3. **Companies verify validity**: Confirms whether a certificate is authentic or has been tampered with.
4. **Revoked certificates return invalid status**: Ensures that revoked credentials cannot be used.

### 🏃 How to Run the Project
We have provided automated scripts in the `test-network` directory to handle the entire lifecycle:

#### Full Automated Setup
```bash
cd test-network
./run_rules.sh
```

#### Run Specific Operations (Issue, Verify, Revoke)
```bash
cd test-network
./execute_steps.sh
```

---

## 📂 Repository Structure
- `chaincode/cert/`: The Go-based smart contract implementation.
- `test-network/`: Automation scripts and network configuration.
- `IMPORTANT RULE.txt`: Key operational guidelines for the project.

---
**Developed by:** Somesh Waghade, Prashant Gangarde, and Pratik.
**Project Link**: [GitHub Repository](https://github.com/somesh-waghade/Academinc-certificate-verification-system.git)
