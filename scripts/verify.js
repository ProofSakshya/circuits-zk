const snarkjs = require("snarkjs");
const fs = require("fs");

async function verify() {
    const vKey = JSON.parse(fs.readFileSync("verification_key.json"));
    const proof = JSON.parse(fs.readFileSync("proof.json"));
    const publicSignals = JSON.parse(fs.readFileSync("public.json"));

    console.time("ZK Proof Verification");
    const res = await snarkjs.groth16.verify(vKey, publicSignals, proof);
    console.timeEnd("ZK Proof Verification");

    if (res === true) {
        console.log("✅ Verification OK");
        return true;
    } else {
        console.error("❌ Invalid proof");
        return false;
    }
}

if (require.main === module) {
    verify().catch(console.error);
}

module.exports = { verify };
