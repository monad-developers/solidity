contract C {
    uint256[] arr1;
    uint256[] arr2;

    function pushToArr1(uint256 v) public {
        arr1.push(v);
    }

    function pushToArr2(uint256 v) public {
        arr2.push(v);
    }

    function getArr1(uint256 i) public view returns (uint256) {
        return arr1[i];
    }

    function getArr2(uint256 i) public view returns (uint256) {
        return arr2[i];
    }

    function lengths() public view returns (uint256, uint256) {
        return (arr1.length, arr2.length);
    }
}
// ====
// compileViaYul: true
// pageAwareStorage: true
// experimental: true
// ----
// lengths() -> 0, 0
// pushToArr1(uint256): 1 ->
// pushToArr1(uint256): 2 ->
// pushToArr2(uint256): 100 ->
// pushToArr2(uint256): 200 ->
// lengths() -> 2, 2
// getArr1(uint256): 0 -> 1
// getArr1(uint256): 1 -> 2
// getArr2(uint256): 0 -> 100
// getArr2(uint256): 1 -> 200
