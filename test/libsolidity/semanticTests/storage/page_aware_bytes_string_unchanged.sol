// Tests that bytes and string types are NOT affected by page-aware storage.
// They should behave identically to the non-page-aware layout.
contract C {
    bytes public data;
    string public text;
    uint256[] public arr;

    function setData(bytes calldata d) public {
        data = d;
    }

    function dataLength() public view returns (uint256) {
        return data.length;
    }

    function setText(string calldata t) public {
        text = t;
    }

    function textLength() public view returns (uint256) {
        return bytes(text).length;
    }

    function pushArr(uint256 v) public {
        arr.push(v);
    }

    function arrLength() public view returns (uint256) {
        return arr.length;
    }
}
// ====
// compileViaYul: true
// pageAwareStorage: true
// experimental: true
// ----
// dataLength() -> 0
// setData(bytes): 0x20, 5, 0x68656c6c6f000000000000000000000000000000000000000000000000000000 ->
// dataLength() -> 5
// textLength() -> 0
// setText(string): 0x20, 11, 0x68656c6c6f20776f726c64000000000000000000000000000000000000000000 ->
// textLength() -> 11
// pushArr(uint256): 42 ->
// arrLength() -> 1
