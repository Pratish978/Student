// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Attendance {
    address public admin;
    mapping(address => uint256) public attendanceCount;

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "Only faculty/admin can mark attendance");
        _;
    }

    function markPresent(address _student) public onlyAdmin {
        attendanceCount[_student]++;
    }

    function getAttendance(address _student) public view returns (uint256) {
        return attendanceCount[_student];
    }
}