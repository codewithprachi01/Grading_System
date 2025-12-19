package com.project.dao;

import com.project.entity.Student;
import com.project.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAOImpl implements StudentDAO {

    @Override
    public boolean addStudent(Student s) throws Exception {
        // Calculate total & grade before saving
        s.calculateTotalAndGrade();

        String sql = "INSERT INTO student (rollno,name,age,section,english,maths,hindi,sst,science,total,grade) " +
                     "VALUES (?,?,?,?,?,?,?,?,?,?,?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, s.getRollno());
            ps.setString(2, s.getName());
            ps.setInt(3, s.getAge());
            ps.setString(4, s.getSection());
            ps.setInt(5, s.getEng());
            ps.setInt(6, s.getMaths());
            ps.setInt(7, s.getHindi());
            ps.setInt(8, s.getSst());
            ps.setInt(9, s.getScience());
            ps.setInt(10, s.getTotal());
            ps.setString(11, s.getGrade());

            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean updateStudent(Student s) throws Exception {
        s.calculateTotalAndGrade();

        String sql = "UPDATE student SET name=?, age=?, section=?, english=?, maths=?, hindi=?, sst=?, science=?, total=?, grade=? " +
                     "WHERE rollno=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, s.getName());
            ps.setInt(2, s.getAge());
            ps.setString(3, s.getSection());
            ps.setInt(4, s.getEng());
            ps.setInt(5, s.getMaths());
            ps.setInt(6, s.getHindi());
            ps.setInt(7, s.getSst());
            ps.setInt(8, s.getScience());
            ps.setInt(9, s.getTotal());
            ps.setString(10, s.getGrade());
            ps.setInt(11, s.getRollno());

            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean deleteStudent(int rollno) throws Exception {
        String sql = "DELETE FROM student WHERE rollno=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, rollno);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public Student getStudentByRollno(int rollno) throws Exception {
        String sql = "SELECT * FROM student WHERE rollno=?";
        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, rollno);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    Student s = new Student();
                    s.setRollno(rs.getInt("rollno"));
                    s.setName(rs.getString("name"));
                    s.setAge(rs.getInt("age"));
                    s.setSection(rs.getString("section"));
                    s.setEng(rs.getInt("english"));
                    s.setMaths(rs.getInt("maths"));
                    s.setHindi(rs.getInt("hindi"));
                    s.setSst(rs.getInt("sst"));
                    s.setScience(rs.getInt("science"));

                    s.calculateTotalAndGrade();
                    return s;
                }
            }
        }
        return null;
    }

    @Override
    public List<Student> getAllStudents() throws Exception {
        String sql = "SELECT * FROM student ORDER BY rollno";
        List<Student> list = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Student s = new Student();
                s.setRollno(rs.getInt("rollno"));
                s.setName(rs.getString("name"));
                s.setAge(rs.getInt("age"));
                s.setSection(rs.getString("section"));
                s.setEng(rs.getInt("english"));
                s.setMaths(rs.getInt("maths"));
                s.setHindi(rs.getInt("hindi"));
                s.setSst(rs.getInt("sst"));
                s.setScience(rs.getInt("science"));

                s.calculateTotalAndGrade();
                list.add(s);
            }
        }
        return list;
    }
}
