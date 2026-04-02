package main

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"

	"github.com/hyperledger/fabric-contract-api-go/contractapi"
)

type SmartContract struct {
	contractapi.Contract
}

type Certificate struct {
	ID     string `json:"id"`
	Hash   string `json:"hash"`
	Owner  string `json:"owner"`
	Status string `json:"status"`
}

// Issue Certificate
func (s *SmartContract) IssueCertificate(ctx contractapi.TransactionContextInterface, id string, data string, owner string) error {
	hash := sha256.Sum256([]byte(data))
	hashString := hex.EncodeToString(hash[:])

	cert := Certificate{
		ID:     id,
		Hash:   hashString,
		Owner:  owner,
		Status: "valid",
	}

	certJSON, _ := json.Marshal(cert)
	return ctx.GetStub().PutState(id, certJSON)
}

// Verify Certificate
func (s *SmartContract) VerifyCertificate(ctx contractapi.TransactionContextInterface, id string, data string) (string, error) {
	certJSON, _ := ctx.GetStub().GetState(id)
	if certJSON == nil {
		return "Certificate not found", nil
	}

	var cert Certificate
	json.Unmarshal(certJSON, &cert)

	hash := sha256.Sum256([]byte(data))
	hashString := hex.EncodeToString(hash[:])

	if cert.Hash == hashString && cert.Status == "valid" {
		return "Certificate is VALID", nil
	}

	return "Certificate is INVALID", nil
}

// Revoke Certificate
func (s *SmartContract) RevokeCertificate(ctx contractapi.TransactionContextInterface, id string) error {
	certJSON, _ := ctx.GetStub().GetState(id)
	if certJSON == nil {
		return fmt.Errorf("Certificate not found")
	}

	var cert Certificate
	json.Unmarshal(certJSON, &cert)

	cert.Status = "revoked"

	newCertJSON, _ := json.Marshal(cert)
	return ctx.GetStub().PutState(id, newCertJSON)
}

func main() {
	chaincode, err := contractapi.NewChaincode(new(SmartContract))
	if err != nil {
		panic(err.Error())
	}

	if err := chaincode.Start(); err != nil {
		panic(err.Error())
	}
}
// Refined certificate verification checks
// Finalized certificate verification checks
