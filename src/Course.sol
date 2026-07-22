// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {CourseAlreadyExists, CourseNotFound} from "./Errors.sol";

struct Course {
    uint256 id;
    string title;
    string teacher;
    uint256 maxStudents;
}

contract CourseRegistry {
    mapping(uint256 => Course) internal courses;
    uint256 public courseCount;

    event CourseCreated(uint256 id, string title);

    modifier courseExists(uint256 id) {
        if (id == 0 || id > courseCount) revert CourseNotFound();
        _;
    }

    function _createCourse(string memory title, string memory teacher, uint256 maxStudents) internal returns (uint256) {
        courseCount++;
        courses[courseCount] = Course(courseCount, title, teacher, maxStudents);
        emit CourseCreated(courseCount, title);
        return courseCount;
    }

    function getCourse(uint256 id) public view courseExists(id) returns (Course memory) {
        return courses[id];
    }

    function _changeTeacher(uint256 id, string memory newTeacher) internal courseExists(id) {
        courses[id].teacher = newTeacher;
    }
}
