//SPDX-License-Identifier:MIT

 pragma solidity ^0.8.28;

 interface  IAgentCertHandler {
   function agentCert(string memory id,string  memory certId,string memory certHash)external onlyOwner;
    function agentCertHash(string memory id,string memory certId)external view returns(string memory);

 }