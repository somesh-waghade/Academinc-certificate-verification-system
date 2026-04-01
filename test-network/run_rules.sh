#!/bin/bash

export PATH=${PWD}/../bin:$PATH

echo "Removing old instances of docker first..."
./network.sh down
docker rm -f $(docker ps -aq) 2>/dev/null || true
docker volume rm -f $(docker volume ls -q) 2>/dev/null || true
docker system prune -f --volumes
docker network prune -f

echo "🔶 STEP 1: Start network and create channel again"
./network.sh up createChannel -c mychannel1

echo "🔶 Deploying the cert chaincode"
./network.sh deployCC -ccn cert -ccp ../chaincode/cert -ccl go -c mychannel1

echo "🔶 STEP 2: Verify again"
docker ps

echo "🔶 STEP 3: Set environment again"
export FABRIC_CFG_PATH=${PWD}/../config/
source ./scripts/envVar.sh
setGlobals 1

sleep 5

echo "🔶 STEP 4: Issue Certificate (University)"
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

sleep 2

echo "🔶 STEP 4(B): Verify (Student / Company)"
setGlobals 2
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","my_degree_data"]}'

echo "🔶 STEP 5: Tampered Check"
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","fake_data"]}'

echo "🔶 STEP 6: Revoke Certificate"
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

sleep 2

echo "🔶 STEP 7: Verify After Revoke"
setGlobals 2
peer chaincode query -C mychannel1 -n cert \
-c '{"Args":["VerifyCertificate","cert1","my_degree_data"]}'
