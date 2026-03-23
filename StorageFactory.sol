// SPDX-License-Identifier: MIT

pragma solidity ^0.8.19;

// import "./SimpleStorage.sol"; // But this will import the entire file (with all the contracts, which we may not want) 

// Named imports are better 
//import {SimpleStorage, SimpleStorage2} from "./SimpleStorage.sol";

import {SimpleStorage} from "./SimpleStorage.sol";




contract StorageFactory{

    // uint256 public favoriteNumber
    // type visibility name
    // SimpleStorage referes to the contract, simpleStorage refers to the variable 

    // SimpleStorage public simpleStorage;
    
    SimpleStorage[] public listOfSimpleStorageContracts;

    function createSimpleStorageContract() public {
        // The "new" keyword allows for deployment of other contracts via this contract 
        // simpleStorage = new SimpleStorage(); // this is how Solidity knows to deploy the contract 

        SimpleStorage newSimpleStorageContract= new SimpleStorage();
        listOfSimpleStorageContracts.push(newSimpleStorageContract);
    }

    function sfStore(
        uint256 _simpleStorageIndex,
        uint256 _simpleStorageNumber
    ) public {
        // Address
        // ABI - Application Binary Interface -> tells our code how it can interact with other contract 
        // SimpleStorage(address(simpleStorageArray[_simpleStorageIndex])).store(_simpleStorageNumber);
        listOfSimpleStorageContracts[_simpleStorageIndex].store(_simpleStorageNumber);
    }

    function sfGet(uint256 _simpleStorageIndex) public view returns (uint256) {
        // return SimpleStorage(address(simpleStorageArray[_simpleStorageIndex])).retrieve();
        return listOfSimpleStorageContracts[_simpleStorageIndex].retrieve();
    }

}