contract C {
    uint constant ONE = 1;
    uint constant OVERFLOW = 2**255 << ONE;

    uint[OVERFLOW + 1] a;

    function testEquivalence() public view returns (bool) {
        uint runTimeResult = 2**255 << ONE;
        return OVERFLOW == runTimeResult;
    }
}
// ----
// testEquivalence() -> true
