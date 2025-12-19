package com.project.dao;

import com.project.entity.Student;
import java.util.List;

public interface StudentDAO {
    boolean addStudent(Student s) throws Exception;
    boolean updateStudent(Student s) throws Exception;
    boolean deleteStudent(int rollno) throws Exception;
    Student getStudentByRollno(int rollno) throws Exception;
    List<Student> getAllStudents() throws Exception;
}
