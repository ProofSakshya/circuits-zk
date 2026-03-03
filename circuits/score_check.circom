pragma circom 2.0.0;

// Reusing the GreaterThan template pattern from age_check
template GreaterEqThan(n) {
    signal input in[2];
    signal output out;

    out <-- in[0] >= in[1] ? 1 : 0;
    out * (1 - out) === 0;
}

template ScoreCheck() {
    // Circom doesn't support floating point. We must use fixed-point arithmetic.
    // E.g., 0.95 is represented as 95 out of 100
    signal input score; // 0 to 100
    signal output isMatch;

    component gte = GreaterEqThan(8);
    gte.in[0] <== score;
    gte.in[1] <== 95; // 95% threshold

    isMatch <== gte.out;
}
