package com.project.controller;

import com.project.entity.Student;
import com.project.service.StudentService;
import com.project.service.StudentServiceImpl;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.ServletException;
import java.io.IOException;


public class ShowResultServlet extends HttpServlet {
    private StudentService service = new StudentServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String rollNoStr = req.getParameter("rollno"); // matches input field name
        try {
            if (rollNoStr == null || rollNoStr.isEmpty()) {
                req.setAttribute("msg", "Please enter roll number.");
            } else {
                int rollNo = Integer.parseInt(rollNoStr);
                Student s = service.getStudent(rollNo);
                if (s == null) {
                    req.setAttribute("msg", "No record found for roll no: " + rollNo);
                } else {
                    req.setAttribute("student", s);
                }
            }
        } catch (NumberFormatException e) {
            req.setAttribute("msg", "Invalid roll number format.");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "Error fetching result: " + e.getMessage());
        }
        req.getRequestDispatcher("showResult.jsp").forward(req, resp);
    }
}
