// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {StudentAlreadyExists, StudentNotFound} from "./Errors.sol";

struct Student {
    uint256 id;
    string name;
    uint256 age;
    bool active;
}

contract StudentRegistry {
    mapping(uint256 => Student) internal students;
    uint256 public studentCount;

    event StudentRegistered(uint256 id, string name);

    modifier studentExists(uint256 id) {
        if (id == 0 || id > studentCount) revert StudentNotFound();
        _;
    }

    function _registerStudent(string memory name, uint256 age) internal returns (uint256) {
        studentCount++;
        students[studentCount] = Student(studentCount, name, age, true);
        emit StudentRegistered(studentCount, name);
        return studentCount;
    }

    function getStudent(uint256 id) public view studentExists(id) returns (Student memory) {
        return students[id];
    }

    function _deactivateStudent(uint256 id) internal studentExists(id) {
        students[id].active = false;
    }
}
