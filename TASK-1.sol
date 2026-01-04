// SPDX-License-Identifier: GPL-3.0 

pragma solidity >=0.5.0 <0.9.0;

//Task 1: Personal Savings Bank
contract Personal_Savings_Account{
    address public owner ;

    constructor() {
    owner = msg.sender; // initially the contract owner is msg.sender
    }  

    event PaymentDone(address indexed payer, uint amount);

    function deposit() public payable {
        emit PaymentDone(msg.sender, msg.value);
    }

    function getbalance() public view returns(uint){
        return address(this).balance;
    }

    function withdraw(uint _amount ) public {
    require(msg.sender == owner, "Not owner");
    require(_amount <= address(this).balance, "Insufficient balance");
    payable(owner).transfer(_amount);
    }
}
