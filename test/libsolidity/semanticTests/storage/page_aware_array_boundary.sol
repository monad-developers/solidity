// Tests array behavior at the 126/127 element page boundary.
// First page holds length + 126 elements (indices 0-125).
// Element 126 spills to the second page.
contract C {
    uint256[] arr;

    function fill(uint256 n) public {
        for (uint256 i = 0; i < n; i++)
            arr.push(i + 1);
    }

    function getLength() public view returns (uint256) {
        return arr.length;
    }

    function get(uint256 i) public view returns (uint256) {
        return arr[i];
    }

    function popAll() public {
        while (arr.length > 0)
            arr.pop();
    }
}
// ====
// compileViaYul: true
// pageAwareStorage: true
// experimental: true
// ----
// fill(uint256): 130 ->
// getLength() -> 130
// get(uint256): 0 -> 1
// get(uint256): 125 -> 126
// get(uint256): 126 -> 127
// get(uint256): 127 -> 128
// get(uint256): 129 -> 130
// popAll() ->
// getLength() -> 0
