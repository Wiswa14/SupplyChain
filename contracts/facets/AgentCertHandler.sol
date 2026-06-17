//SPDX-License-Identifier:MIT

 pragma solidity ^0.8.28;
import "@openzeppelin/contracts/access/Ownable.sol";

contract AgentCertHandler is Ownable {
 constructor() Ownable(msg.sender){}

 mapping(string => mapping(string=> string)) public agentCerts;

  function agentCert(string memory id,string  memory certId,string memory certHash)external onlyOwner{
    require(bytes(id).length > 0 && bytes(certHash).length > 0, "Invalid Agent Id");
    agentCerts[id][certId] = certHash;
  }

  function agentCertHash(string memory id,string memory certId)external view returns(string memory) {
    require(bytes(id).length > 0,"Invalid Input");
    return agentCerts[id][certId];
  }
}
