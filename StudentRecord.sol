// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title Student Record System
/// @notice College admin adds student records on-chain.
/// Anyone can read and verify a record, but only the admin can add or update it.
/// Records can never be deleted, so a degree or marksheet can always be verified.
contract StudentRecord {

    struct Student {
        uint256 rollNo;
        string name;
        string course;
        uint256 semester;
        string grade;
        bool exists;
    }

    address public admin;
    mapping(uint256 => Student) public students;
    uint256 public studentCount;

    event StudentAdded(uint256 indexed rollNo, string name, string course);
    event StudentUpdated(uint256 indexed rollNo, string grade);

    modifier onlyAdmin() {
        require(msg.sender == admin, "Only admin can do this");
        _;
    }

    constructor() {
        admin = msg.sender;
    }

    /// @notice Add a new student record. Only admin.
    function addStudent(
        uint256 _rollNo,
        string memory _name,
        string memory _course,
        uint256 _semester,
        string memory _grade
    ) public onlyAdmin {
        require(!students[_rollNo].exists, "Student already exists");
        students[_rollNo] = Student(_rollNo, _name, _course, _semester, _grade, true);
        studentCount++;
        emit StudentAdded(_rollNo, _name, _course);
    }

    /// @notice Read a full student record by roll number. Anyone can call this.
    function getStudent(uint256 _rollNo)
        public
        view
        returns (uint256, string memory, string memory, uint256, string memory)
    {
        require(students[_rollNo].exists, "Student not found");
        Student memory s = students[_rollNo];
        return (s.rollNo, s.name, s.course, s.semester, s.grade);
    }

    /// @notice Change the grade of an existing student. Only admin.
    function updateGrade(uint256 _rollNo, string memory _newGrade) public onlyAdmin {
        require(students[_rollNo].exists, "Student not found");
        students[_rollNo].grade = _newGrade;
        emit StudentUpdated(_rollNo, _newGrade);
    }

    /// @notice Quick check: does a record exist for this roll number?
    function verifyStudent(uint256 _rollNo) public view returns (bool) {
        return students[_rollNo].exists;
    }
}
