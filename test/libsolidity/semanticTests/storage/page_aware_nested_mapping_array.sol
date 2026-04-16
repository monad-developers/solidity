// Tests nested containers: mapping of arrays, array of structs with mappings.
contract C {
    mapping(uint256 => uint256[]) public mapOfArrays;

    mapping(uint256 => mapping(uint256 => uint256)) public nestedMap;

    function pushToMap(uint256 key, uint256 val) public {
        mapOfArrays[key].push(val);
    }

    function getFromMap(uint256 key, uint256 idx) public view returns (uint256) {
        return mapOfArrays[key][idx];
    }

    function mapOfArraysLength(uint256 key) public view returns (uint256) {
        return mapOfArrays[key].length;
    }

    function setNested(uint256 a, uint256 b, uint256 val) public {
        nestedMap[a][b] = val;
    }

    function getNested(uint256 a, uint256 b) public view returns (uint256) {
        return nestedMap[a][b];
    }
}
// ====
// compileViaYul: true
// pageAwareStorage: true
// experimental: true
// ----
// mapOfArraysLength(uint256): 1 -> 0
// pushToMap(uint256,uint256): 1, 10 ->
// pushToMap(uint256,uint256): 1, 20 ->
// pushToMap(uint256,uint256): 2, 30 ->
// mapOfArraysLength(uint256): 1 -> 2
// mapOfArraysLength(uint256): 2 -> 1
// getFromMap(uint256,uint256): 1, 0 -> 10
// getFromMap(uint256,uint256): 1, 1 -> 20
// getFromMap(uint256,uint256): 2, 0 -> 30
// setNested(uint256,uint256,uint256): 5, 10, 42 ->
// getNested(uint256,uint256): 5, 10 -> 42
// getNested(uint256,uint256): 5, 11 -> 0
