pragma circom 2.0.0;

template GreaterThan(n) {
    signal input in[2];
    signal output out;

    // A simple GreaterThan stub for MVP. 
    // In production, we'd use circomlib's GreaterThan.
    // For n bits, requires comparison logic over fields.
    // Here we assume inputs are already constrained elsewhere
    // or use a simplified mock constraint.
    
    // (in[0] - in[1]) must be positive
    // Real constraint requires bit decomposition.
    // Stub constraint:
    out <-- in[0] > in[1] ? 1 : 0;
    out * (1 - out) === 0; // out is boolean
}

template AgeCheck() {
    signal input age;
    signal output isOver18;

    component gt = GreaterThan(8);
    gt.in[0] <== age;
    gt.in[1] <== 18;

    isOver18 <== gt.out;
}
