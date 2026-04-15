uint8 constant UNSIGNED = 16;
int8 constant SIGNED = 16;
contract C {
    // should be 0
    uint8 constant public URESULT = UNSIGNED << 5;
    int8 constant public SRESULT = SIGNED << 2;
    // use as array length so constant values are evaluated in comptime
    uint[URESULT + 1] a;
    uint[SRESULT] b;

    function testEquivalence() public view returns (bool) {
        uint8 runTimeUResult = UNSIGNED << 5;
        int8 runTimeSResult = SIGNED << 2;

        return
            URESULT == runTimeUResult &&
            SRESULT == runTimeSResult
        ;
    }
}
// ----
// testEquivalence() -> true
