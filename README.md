=> Personal Savings Bank

- An owner address variable is created to store the address of the account that deploys the smart contract.
- The owner is assigned the deployer’s address.
- This allows the contract to permanently identify who owns the contract.

- Ownership is secured using require statements inside the withdraw() function.
- require(msg.sender == owner) ensures that only the owner can withdraw Ether from the contract.
- require(_amount <= address(this).balance) ensures the owner cannot withdraw more ether than the available balance.

=> Alternative Approach (Instead of using require)

The same ownership and balance-checking logic implemented using require can also be written using if-else statements but not prefered because with require the code is short and in more readable format:
```solidity
function withdraw(uint _amount) public {
    if (msg.sender == owner && _amount <= address(this).balance) {
        payable(owner).transfer(_amount);
    } else {
        revert("Insufficient balance or not owner");
    }
}



