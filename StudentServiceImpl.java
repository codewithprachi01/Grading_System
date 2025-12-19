package com.project.service;

import com.project.dao.StudentDAO;
import com.project.dao.StudentDAOImpl;
import com.project.entity.Student;

import java.util.List;

public class StudentServiceImpl implements StudentService {

    private StudentDAO dao = new StudentDAOImpl();

    @Override
    public boolean addStudent(Student s) throws Exception {
        s.calculateTotalAndGrade(); // use entity method
        return dao.addStudent(s);
    }

    @Override
    public boolean updateStudent(Student s) throws Exception {
        s.calculateTotalAndGrade();
        return dao.updateStudent(s);
    }

    @Override
    public boolean deleteStudent(int rollno) throws Exception {
        return dao.deleteStudent(rollno);
    }

    @Override
    public Student getStudent(int rollno) throws Exception {
        return dao.getStudentByRollno(rollno);
    }

    @Override
    public List<Student> getAllStudents() throws Exception {
        return dao.getAllStudents();
    }
}
