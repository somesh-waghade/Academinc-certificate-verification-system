# 🎓 Certificate Blockchain Project

This project implements a decentralized certificate issuance and verification system using Hyperledger Fabric. It allows universities to issue digital certificates and students/employers to verify them securely.

## 📋 Prerequisites

Before running the project, ensure you have the following installed:
- **Windows Subsystem for Linux (WSL2)**: All commands must be run inside a WSL terminal.
- **Docker Desktop**: Ensure Docker is running and "Use the WSL 2 based engine" is enabled in settings.
- **JQ**: Required for JSON processing in Fabric scripts.
  ```bash
  sudo apt-get update && sudo apt-get install -y jq
  ```

## 🚀 Quick Start (Automated)

We have provided all-in-one scripts to handle the complex setup and execution.

### 1. Full Setup & Execution
This script will clean up old Docker instances, start the network, create the channel, deploy the chaincode, and execute all test steps.
```bash
./run_rules.sh
```

### 2. Manual Project Operations
If the network is already running and chaincode is deployed, you can run the issuance/verification tests specifically:
```bash
./execute_steps.sh
```

---

## 🛠️ Manual Execution Steps

If you prefer to run steps individually, follow this sequence:

### Phase 1: Network Setup
Remove old instances and bring up the network:
```bash
./network.sh down
./network.sh up createChannel -c mychannel1
```

### Phase 2: Deploy Chaincode
Deploy the `cert` smart contract to the channel:
```bash
./network.sh deployCC -ccn cert -ccp ../chaincode/cert -ccl go -c mychannel1
```

### Phase 3: Project Operations
Set the environment variables for **Organization 1 (University)**:
```bash
export FABRIC_CFG_PATH=$PWD/../config/
source ./scripts/envVar.sh
setGlobals 1
```

**Issue a Certificate:**
```bash
peer chaincode invoke -o localhost:7050 \
--ordererTLSHostnameOverride orderer.example.com \
--tls --cafile $ORDERER_CA \
-C mychannel1 -n cert \
--peerAddresses localhost:7051 \
--tlsRootCertFiles $PEER0_ORG1_CA \
--peerAddresses localhost:9051 \
--tlsRootCertFiles $PEER0_ORG2_CA \
--waitForEvent \
-c '{"function":"IssueCertificate","Args":["cert1","my_degree_data","Prashant"]}'
```

**Verify a Certificate (as Student/Company):**
Set environment for **Organization 2**:
```bash
setGlobals 2
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","my_degree_data"]}'
```

**Revoke a Certificate:**
Switch back to **Organization 1**:
```bash
setGlobals 1
peer chaincode invoke -o localhost:7050 \
--ordererTLSHostnameOverride orderer.example.com \
--tls --cafile $ORDERER_CA \
-C mychannel1 -n cert \
--peerAddresses localhost:7051 \
--tlsRootCertFiles $PEER0_ORG1_CA \
--peerAddresses localhost:9051 \
--tlsRootCertFiles $PEER0_ORG2_CA \
--waitForEvent \
-c '{"function":"RevokeCertificate","Args":["cert1"]}'
```

## 📁 Project Structure
- `chaincode/cert/`: Contains the Go smart contract logic.
- `test-network/run_rules.sh`: Master automation script.
- `test-network/execute_steps.sh`: Operation-only automation script.
- `IMPORTANT RULE.txt`: Original reference for required steps.

---
**Note**: Always ensure you are in the `test-network` directory in your WSL terminal before running these commands.
