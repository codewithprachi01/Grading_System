package com.project.controller;

import com.project.entity.Student;
import com.project.service.StudentService;
import com.project.service.StudentServiceImpl;

import javax.servlet.ServletException;
import javax.servlet.http.*;
import java.io.IOException;

public class AddStudentServlet extends HttpServlet {
    private StudentService service = new StudentServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // Show the add student form
        req.getRequestDispatcher("addStudent.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        try {
            // Validate and read form parameters
            String rollNoStr = req.getParameter("rollNo");
            String name = req.getParameter("name");
            String ageStr = req.getParameter("age");
            String section = req.getParameter("section");
            String engStr = req.getParameter("eng");
            String mathsStr = req.getParameter("maths");
            String hindiStr = req.getParameter("hindi");
            String sstStr = req.getParameter("sst");
            String scienceStr = req.getParameter("science");

            if (rollNoStr == null || rollNoStr.isEmpty() ||
                name == null || name.isEmpty() ||
                ageStr == null || ageStr.isEmpty() ||
                section == null || section.isEmpty() ||
                engStr == null || engStr.isEmpty() ||
                mathsStr == null || mathsStr.isEmpty() ||
                hindiStr == null || hindiStr.isEmpty() ||
                sstStr == null || sstStr.isEmpty() ||
                scienceStr == null || scienceStr.isEmpty()) {

                req.setAttribute("msg", "All fields are required!");
                req.getRequestDispatcher("addStudent.jsp").forward(req, resp);
                return;
            }

            // Convert numeric values
            int rollNo = Integer.parseInt(rollNoStr);
            int age = Integer.parseInt(ageStr);
            int eng = Integer.parseInt(engStr);
            int maths = Integer.parseInt(mathsStr);
            int hindi = Integer.parseInt(hindiStr);
            int sst = Integer.parseInt(sstStr);
            int science = Integer.parseInt(scienceStr);

            // Create Student object
            Student student = new Student(rollNo, name, age, section, eng, maths, hindi, sst, science);

            // Add student via service
            service.addStudent(student);

            // Redirect to view all students after adding
            resp.sendRedirect("viewAll");

        } catch (NumberFormatException e) {
            req.setAttribute("msg", "Please enter valid numbers for rollNo, age, and marks.");
            req.getRequestDispatcher("addStudent.jsp").forward(req, resp);
        } catch (Exception e) {
            e.printStackTrace();
            req.setAttribute("msg", "Error adding student: " + e.getMessage());
            req.getRequestDispatcher("addStudent.jsp").forward(req, resp);
        }
    }
}
