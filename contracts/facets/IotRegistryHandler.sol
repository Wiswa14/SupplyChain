
// SPDX-License-Identifier: MIT

import "@openzeppelin/contracts/access/Ownable.sol";
pragma solidity  >0.8.28;
//this contract helps us to do the register the participants(agent,manufacturer,insurance,providers)
contract IotRegistryHandler is Ownable{
    constructor() Ownable(msg.sender) {}

    struct iotRegistry{
        string id;
        string mdhash;
        bool isRegistered;
        address walletAddress; 
    }

    mapping(string => iotRegistry) public iotRegistries;


    function register(
    string memory id,
    string memory mdhash,
    address  walletAddress
) external {

    require(bytes(id).length > 0, "Invalid id");
    require(bytes(mdhash).length > 0, "Invalid hash");
    require(!iotRegistries[id].isRegistered, "Already registered");

    iotRegistries[id] = iotRegistry({
        id: id,
        mdhash: mdhash,
        isRegistered: true,
        walletAddress:walletAddress 
    });
} 
    
    function getRegistry(
    string memory id
) external view returns (iotRegistry memory) {
     require(bytes(id).length > 0, "Invalid id");
    require(iotRegistries[id].isRegistered, "Record not found");

    return iotRegistries[id];
}

function updateHash(string memory id, string memory mdhash ) external  onlyOwner{
      require(bytes(id).length > 0, "Invalid id");
    require(bytes(mdhash).length > 0, "Invalid hash");
    iotRegistries[id].mdhash = mdhash;

}

function getHash(string memory id)public view returns(string memory){
     require(bytes(id).length > 0, "Invalid id");
     return iotRegistries[id].mdhash;
}
}