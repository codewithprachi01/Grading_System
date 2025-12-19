package com.project.controller;

import com.project.entity.Student;
import com.project.service.StudentService;
import com.project.service.StudentServiceImpl;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.ServletException;
import java.io.IOException;
import java.util.List;


public class ViewAllStudentsServlet extends HttpServlet {
    private StudentService service = new StudentServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            List<Student> list = service.getAllStudents();
            req.setAttribute("students", list);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "Error fetching students: " + e.getMessage());
        }
        req.getRequestDispatcher("viewAllStudents.jsp").forward(req, resp);
    }
}
