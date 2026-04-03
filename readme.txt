🎓 ACADEMIC CERTIFICATE VERIFICATION SYSTEM - MANUAL COMMANDS

Follow these steps in your WSL terminal to run the project manually.

---

### PRE-REQUISITES
Ensure you have JQ installed:
sudo apt-get update && sudo apt-get install -y jq

---

### STEP 1: CLEANUP EXISTING NETWORK
Navigate to the test-network directory:
cd test-network

Remove old containers and artifacts:
./network.sh down

---

### STEP 2: START NETWORK AND CREATE CHANNEL
Bring up the network and create 'mychannel1':
./network.sh up createChannel -c mychannel1 -ca

---

### STEP 3: DEPLOY THE CERTIFICATE CHAINCODE
Deploy the smart contract (Go implementation):
./network.sh deployCC -ccn cert -ccp ../chaincode/cert -ccl go -c mychannel1

---

### STEP 4: SET ENVIRONMENT FOR UNIVERSITY (ORG1)
Copy and paste these commands to set up your identity as the University:
export FABRIC_CFG_PATH=$PWD/../config/
source ./scripts/envVar.sh
setGlobals 1

---

### STEP 5: ISSUE A CERTIFICATE (ORG1)
Run this command to issue a certificate for 'Prashant' with ID 'cert1':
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

---

### STEP 6: VERIFY AS A COMPANY (ORG2)
Switch to the Company identity (Org2) and verify the certificate:
setGlobals 2

peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","my_degree_data"]}'

---

### STEP 7: TAMPERED CHECK (ORG2)
Verify what happens if the data is fake:
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","fake_data"]}'

---

### STEP 8: REVOKE CERTIFICATE (ORG1)
Switch back to University (Org1) to revoke the certificate:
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

---

### STEP 9: VERIFY AFTER REVOCATION (ORG2)
Final check to confirm the certificate is now invalid:
setGlobals 2

peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","my_degree_data"]}'

---
📌 IMPORTANT: Ensure Docker Desktop is running before starting!
