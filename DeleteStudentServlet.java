package com.project.controller;

import com.project.service.StudentService;
import com.project.service.StudentServiceImpl;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import javax.servlet.ServletException;
import java.io.IOException;

@WebServlet("/deleteStudent")
public class DeleteStudentServlet extends HttpServlet {
    private StudentService service = new StudentServiceImpl();

    protected void doPost(javax.servlet.http.HttpServletRequest req, javax.servlet.http.HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            int rollno = Integer.parseInt(req.getParameter("rollno"));
            boolean ok = service.deleteStudent(rollno);
            req.setAttribute("msg", ok ? "Deleted successfully." : "Delete failed.");
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "Error: " + e.getMessage());
        }
        req.getRequestDispatcher("deleteStudent.jsp").forward(req, resp);
    }
}
