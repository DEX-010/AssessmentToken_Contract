project setup:

This is an erc20 Token contract that is tailored to bound transactions within an onchain game;
Inheriting from Open zeppelin's contract which is secure, end to end implementation of the Token standard; 

Foundry was used opposed to hardhat for it's simplicity and quick integration testing, Unit testing and optimisation of the Token contract

This contract was designed in a way that it could be run on multiple chains(TestNet and mainnet); Modificatons to the Network chains can be applied in future versions of this contract. 
The HelperConfig script contains specificatons of Networks/chains, this contract can be deployed on.

Unit Tests are carried out fully within the contract to ensure battletested code; to test out functions
declared within contract

