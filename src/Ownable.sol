// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {AccessDenied} from "./Errors.sol";

contract Ownable {
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        if (msg.sender != owner) revert AccessDenied();
        _;
    }
}
