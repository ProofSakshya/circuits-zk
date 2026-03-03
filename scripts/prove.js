const snarkjs = require("snarkjs");
const fs = require("fs");

async function prove(input) {
    console.time("ZK Proof Generation");
    const { proof, publicSignals } = await snarkjs.groth16.fullProve(
        input,
        "kyc_verifier_js/kyc_verifier.wasm",
        "kyc_verifier_final.zkey"
    );
    console.timeEnd("ZK Proof Generation");

    console.log("Proof: ");
    console.log(JSON.stringify(proof, null, 1));
    console.log("Public Signals: ");
    console.log(publicSignals);

    fs.writeFileSync("proof.json", JSON.stringify(proof));
    fs.writeFileSync("public.json", JSON.stringify(publicSignals));

    return { proof, publicSignals };
}

// Example usage when run directly
if (require.main === module) {
    const sampleInput = {
        userPubKeyHash: "123456789", // Mock hash
        age: 25,
        biometricScore: 98 // 98%
    };
    prove(sampleInput).catch(console.error);
}

module.exports = { prove };
