contract C {
    uint256[] arr;

    function pushAndGet(uint256 v) public returns (uint256) {
        arr.push(v);
        return arr[arr.length - 1];
    }

    function getLength() public view returns (uint256) {
        return arr.length;
    }

    function get(uint256 i) public view returns (uint256) {
        return arr[i];
    }

    function popAndGetLength() public returns (uint256) {
        arr.pop();
        return arr.length;
    }

    function pushMultiple() public returns (uint256, uint256, uint256) {
        arr.push(10);
        arr.push(20);
        arr.push(30);
        return (arr[0], arr[1], arr[2]);
    }

    function clearAll() public {
        while (arr.length > 0)
            arr.pop();
    }
}
// ====
// compileViaYul: true
// pageAwareStorage: true
// experimental: true
// ----
// getLength() -> 0
// pushAndGet(uint256): 42 -> 42
// getLength() -> 1
// get(uint256): 0 -> 42
// pushAndGet(uint256): 99 -> 99
// getLength() -> 2
// get(uint256): 1 -> 99
// popAndGetLength() -> 1
// get(uint256): 0 -> 42
// clearAll() ->
// getLength() -> 0
// pushMultiple() -> 10, 20, 30
// getLength() -> 3
