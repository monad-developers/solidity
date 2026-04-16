contract C {
    struct Data {
        uint256 a;
        uint256 b;
        uint256 c;
    }

    mapping(uint256 => Data) public store;
    mapping(address => uint256) public balances;

    function setData(uint256 key, uint256 a, uint256 b, uint256 c) public {
        store[key] = Data(a, b, c);
    }

    function getData(uint256 key) public view returns (uint256, uint256, uint256) {
        Data storage d = store[key];
        return (d.a, d.b, d.c);
    }

    function setBalance(address who, uint256 amount) public {
        balances[who] = amount;
    }

    function getBalance(address who) public view returns (uint256) {
        return balances[who];
    }
}
// ====
// compileViaYul: true
// pageAwareStorage: true
// experimental: true
// ----
// getData(uint256): 1 -> 0, 0, 0
// setData(uint256,uint256,uint256,uint256): 1, 10, 20, 30 ->
// getData(uint256): 1 -> 10, 20, 30
// setData(uint256,uint256,uint256,uint256): 2, 40, 50, 60 ->
// getData(uint256): 2 -> 40, 50, 60
// getData(uint256): 1 -> 10, 20, 30
// setBalance(address,uint256): 0x1234, 100 ->
// getBalance(address): 0x1234 -> 100
// getBalance(address): 0x5678 -> 0
