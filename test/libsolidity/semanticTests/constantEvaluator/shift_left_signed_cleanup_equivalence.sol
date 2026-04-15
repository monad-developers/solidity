contract C {
    int8 constant NEG = -63;
    int8 constant POS = 63;
    // should be 4 -> 1100 0001 << 2 = 0000 0100
    int8 constant public NLEFT_OPERAND = NEG << 2;
    // should be -4 -> 0011 1111 << 2 = 1111 1100
    int8 constant public PLEFT_OPERAND = POS << 2;
    // use as array length so constant values are evaluated in compTime
    uint[NLEFT_OPERAND] a;
    uint[PLEFT_OPERAND * -1] b;

    function testEquivalence() public view returns (bool) {
        int8 runTimeNResult = NEG << 2;
        int8 runTimePResult = POS << 2;

        return
            NLEFT_OPERAND == runTimeNResult &&
            PLEFT_OPERAND == runTimePResult
        ;
    }
}
// ----
// testEquivalence() -> true
