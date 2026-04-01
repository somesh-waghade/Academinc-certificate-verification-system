#!/bin/bash

# Ensure FABRIC_CFG_PATH and PATH
export FABRIC_CFG_PATH=${PWD}/../config/
export PATH=${PWD}/../bin:$PATH

source ./scripts/envVar.sh

echo "🔶 STEP 4: Issue Certificate (University)"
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
-c '{"function":"IssueCertificate","Args":["cert1","my_degree_data","Prashant"]}'

echo -e "\n🔶 STEP 4(B): Verify (Student / Company)"
setGlobals 2
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","my_degree_data"]}'

echo -e "\n🔶 STEP 5: Tampered Check"
setGlobals 2
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","fake_data"]}'

echo -e "\n🔶 STEP 6: Revoke Certificate"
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

echo -e "\n🔶 STEP 7: Verify After Revoke"
setGlobals 2
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","my_degree_data"]}'
