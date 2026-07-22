// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.13;

import {Ownable} from "./Ownable.sol";
import {StudentRegistry} from "./Student.sol";
import {CourseRegistry} from "./Course.sol";
import {
    StudentAlreadyExists,
    StudentNotFound,
    CourseNotFound,
    CourseFull,
    StudentAlreadyEnrolled,
    StudentNotEnrolled
} from "./Errors.sol";

contract University is Ownable, StudentRegistry, CourseRegistry {
    // courseId массив айди студентов записанных на курс
    mapping(uint256 => uint256[]) internal courseStudents;
    // courseId и studentId записан ли для проверки удаления
    mapping(uint256 => mapping(uint256 => bool)) internal isEnrolled;

    event StudentEnrolled(uint256 courseId, uint256 studentId);
    event StudentRemoved(uint256 courseId, uint256 studentId);

    constructor() Ownable() {}

    // регистрация нового студента
    function registerStudent(string memory name, uint256 age) public onlyOwner returns (uint256) {
        return _registerStudent(name, age);
    }

    // создание нового курса
    function createCourse(string memory title, string memory teacher, uint256 maxStudents)
        public
        onlyOwner
        returns (uint256)
    {
        return _createCourse(title, teacher, maxStudents);
    }

    // записать студента на курс
    function enrollStudent(uint256 courseId, uint256 studentId)
        public
        onlyOwner
        courseExists(courseId)
        studentExists(studentId)
    {
        if (isEnrolled[courseId][studentId]) revert StudentAlreadyEnrolled();
        if (courseStudents[courseId].length >= courses[courseId].maxStudents) revert CourseFull();

        courseStudents[courseId].push(studentId);
        isEnrolled[courseId][studentId] = true;

        emit StudentEnrolled(courseId, studentId);
    }

    // получение id студентов на курсе
    function getCourseStudents(uint256 courseId) public view courseExists(courseId) returns (uint256[] memory) {
        return courseStudents[courseId];
    }

    // удаление студента с курса
    function removeStudentFromCourse(uint256 courseId, uint256 studentId)
        public
        onlyOwner
        courseExists(courseId)
        studentExists(studentId)
    {
        if (!isEnrolled[courseId][studentId]) revert StudentNotEnrolled();

        uint256[] storage list = courseStudents[courseId];
        for (uint256 i = 0; i < list.length; i++) {
            if (list[i] == studentId) {
                list[i] = list[list.length - 1];
                list.pop();
                break;
            }
        }
        isEnrolled[courseId][studentId] = false;

        emit StudentRemoved(courseId, studentId);
    }

    // деактивация студента
    function deactivateStudent(uint256 studentId) public onlyOwner {
        _deactivateStudent(studentId);
    }
}
