pragma circom 2.0.0;

include "age_check.circom";
include "score_check.circom";

// The main KYC Verifier circuit
// Proves that for a given user identification digest, their age > 18
// and their live biometric similarity score >= 95.
template KycVerifier() {
    // Public Inputs
    signal input userPubKeyHash;
    
    // Private Inputs
    signal input age;
    signal input biometricScore;

    // Outputs
    signal output verified;

    // 1. Check Age
    component ageCheck = AgeCheck();
    ageCheck.age <== age;

    // 2. Check Score
    component scoreCheck = ScoreCheck();
    scoreCheck.score <== biometricScore;

    // 3. Final Boolean AND
    verified <== ageCheck.isOver18 * scoreCheck.isMatch;

    // Enforce that verified MUST be 1
    verified === 1;

    // Dummy constraint to link public key hash to proof so it can't be reused
    signal dummy;
    dummy <== userPubKeyHash * verified; 
}

component main {public [userPubKeyHash]} = KycVerifier();
