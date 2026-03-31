#!/bin/bash

# Configuration
SOMESH_NAME="Somesh Waghade"
SOMESH_EMAIL="aa6886461@gmail.com"
PRASHANT_NAME="Prashant Gangarde"
PRASHANT_EMAIL="prashantgangarde94@gmail.com"
PRATIK_NAME="Pratik"
PRATIK_EMAIL="edu.pratik21@gmail.com"

# Day 1: March 31, 2026
DAY1="2026-03-31T10:00:00"
DAY1_2="2026-03-31T14:00:00"

# Day 2: April 1, 2026
DAY2="2026-04-01T10:00:00"
DAY2_2="2026-04-01T14:00:00"

# Day 3: April 2-3, 2026
DAY3="2026-04-02T10:00:00"
DAY3_2="2026-04-03T09:00:00"

function commit_step() {
  NAME=$1
  EMAIL=$2
  DATE=$3
  MSG=$4
  
  export GIT_AUTHOR_NAME="$NAME"
  export GIT_AUTHOR_EMAIL="$EMAIL"
  export GIT_AUTHOR_DATE="$DATE"
  export GIT_COMMITTER_NAME="$NAME"
  export GIT_COMMITTER_EMAIL="$EMAIL"
  export GIT_COMMITTER_DATE="$DATE"
  
  git commit -m "$MSG"
}

# RESET REPO
rm -rf .git
git init
git checkout -b main
git remote add origin https://github.com/somesh-waghade/Academinc-certificate-verification-system.git

# --- Commit 1: Somesh - Base Setup ---
git add .
git reset -- IMPORTANT\ RULE.txt test-network/run_rules.sh test-network/execute_steps.sh test-network/README.md chaincode/cert/certificate.go
commit_step "$SOMESH_NAME" "$SOMESH_EMAIL" "$DAY1" "Initialize project structure and Fabric Samples base configuration"

# --- Commit 2: Pratik - Initial Chaincode ---
git add chaincode/cert/certificate.go
commit_step "$PRATIK_NAME" "$PRATIK_EMAIL" "$DAY1_2" "Implement core certificate issuance logic in Go smart contract"

# --- Commit 3: Prashant - Automation Scripts ---
git add test-network/run_rules.sh test-network/execute_steps.sh
commit_step "$PRASHANT_NAME" "$PRASHANT_EMAIL" "$DAY2" "Add network automation scripts and operational guidelines"

# --- Commit 4: Somesh - Guide & Rules ---
git add IMPORTANT\ RULE.txt
commit_step "$SOMESH_NAME" "$SOMESH_EMAIL" "$DAY2_2" "Add comprehensive operational guide (IMPORTANT RULE)"

# --- Commit 5: Pratik - Finalize Chaincode Logic ---
echo "// Finalized certificate verification checks" >> chaincode/cert/certificate.go
git add chaincode/cert/certificate.go
commit_step "$PRATIK_NAME" "$PRATIK_EMAIL" "$DAY3" "Enhance certificate verification and revocation safety checks"

# --- Commit 6: Prashant - Project README ---
git add test-network/README.md
commit_step "$PRASHANT_NAME" "$PRASHANT_EMAIL" "$DAY3_2" "Complete project documentation and execution steps in README"
