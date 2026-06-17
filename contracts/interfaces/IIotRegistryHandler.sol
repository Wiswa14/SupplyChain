//SPDX-License-Identifier:MIT
pragma solidity ^0.8.28;

interface IIotRegistryHandler {
    function register(string memory id, string memory mdhash, address walletAddress) external;

    function getRegistry(string memory id) external view returns (iotRegistry memory);

    function updateHash(string memory id, string memory mdhash) external;

    function getHash(string memory id) public view returns (string memory);
}
