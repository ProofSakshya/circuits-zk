#!/bin/bash
set -e

# Compile circuit
circom circuits/kyc_verifier.circom --r1cs --wasm --sym

# Phase 1: Powers of Tau
snarkjs powersoftau new bn128 12 pot12_0000.ptau -v
snarkjs powersoftau contribute pot12_0000.ptau pot12_0001.ptau --name="Phase 1" -v -e="some random text"
snarkjs powersoftau prepare phase2 pot12_0001.ptau pot12_final.ptau -v

# Phase 2: Circuit Specific Setup
snarkjs groth16 setup kyc_verifier.r1cs pot12_final.ptau kyc_verifier_0000.zkey
snarkjs zkey contribute kyc_verifier_0000.zkey kyc_verifier_final.zkey --name="Phase 2" -v -e="another random text"

# Export Verification Key
snarkjs zkey export verificationkey kyc_verifier_final.zkey verification_key.json

echo "✅ ZKP Setup Complete"
