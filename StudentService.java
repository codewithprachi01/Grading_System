package com.project.service;

import com.project.entity.Student;
import java.util.List;

public interface StudentService {
    boolean addStudent(Student s) throws Exception;
    boolean updateStudent(Student s) throws Exception;
    boolean deleteStudent(int rollno) throws Exception; // int, matches DAO
    Student getStudent(int rollno) throws Exception;    // int, matches DAO
    List<Student> getAllStudents() throws Exception;
}
