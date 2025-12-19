package com.project.controller;

import com.project.entity.Student;
import com.project.service.StudentService;
import com.project.service.StudentServiceImpl;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.ServletException;
import java.io.IOException;

public class UpdateStudentServlet extends HttpServlet {
    private StudentService service = new StudentServiceImpl();
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            Student s = new Student();
            s.setRollno(Integer.parseInt(req.getParameter("rollno"))); // parse to int
            s.setName(req.getParameter("name"));
            s.setAge(Integer.parseInt(req.getParameter("age")));
            s.setSection(req.getParameter("section"));
            s.setEng(Integer.parseInt(req.getParameter("english")));       // correct method
            s.setMaths(Integer.parseInt(req.getParameter("maths")));
            s.setHindi(Integer.parseInt(req.getParameter("hindi")));
            s.setSst(Integer.parseInt(req.getParameter("sst")));
            s.setScience(Integer.parseInt(req.getParameter("science")));

            boolean ok = service.updateStudent(s);
            req.setAttribute("msg", ok ? "Student updated successfully." : "Update failed.");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "Error: " + e.getMessage());
        }
        req.getRequestDispatcher("updateStudent.jsp").forward(req, resp);
    }


    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String rollNoStr = req.getParameter("rollno");
        if (rollNoStr != null && !rollNoStr.isEmpty()) {
            try {
                int rollNo = Integer.parseInt(rollNoStr); // convert to int
                Student s = service.getStudent(rollNo);    // service expects int
                req.setAttribute("studentObj", s);
            } catch (Exception e) {
                e.printStackTrace();
                req.setAttribute("msg", "Error fetching student: " + e.getMessage());
            }
        }
        req.getRequestDispatcher("updateStudent.jsp").forward(req, resp);
    }
}
