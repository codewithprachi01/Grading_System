<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(to right, #e0f7fa, #f1f8e9);
            margin: 0;
            padding: 0;
        }
        .container {
            background-color: white;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.2);
            width: 650px;
            margin: 50px auto;
            text-align: center;
        }
        h2 {
            color: #333;
            background: linear-gradient(to right, #6a11cb, #2575fc);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-size: 28px;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            font-size: 16px;
        }
        th, td {
            padding: 12px;
            border: 1px solid #ccc;
            text-align: left;
        }
        th {
            background: linear-gradient(to right, #ff6a00, #ee0979);
            color: white;
        }
        tr:nth-child(even) {
            background-color: #f3f3f3;
        }
        tr:nth-child(odd) {
            background-color: #ffffff;
        }
        .msg {
            color: #d32f2f;
            font-weight: bold;
            margin-top: 15px;
        }
        a {
            display: inline-block;
            margin-top: 15px;
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 8px;
            background: linear-gradient(to right, #00b894, #00cec9);
            font-weight: bold;
            transition: 0.3s;
        }
        a:hover {
            background: linear-gradient(to right, #00cec9, #00b894);
        }
    </style>
</head>
<body>
<div class="container">
<h2>Student Result</h2>

<% 
    com.project.entity.Student student = (com.project.entity.Student) request.getAttribute("student");
    String msg = (String) request.getAttribute("msg");
%>

<% if (msg != null) { %>
    <p class="msg"><%= msg %></p>
<% } else if (student != null) { %>
    <table>
        <tr><th>Roll No</th><td><%= student.getRollno() %></td></tr>
        <tr><th>Name</th><td><%= student.getName() %></td></tr>
        <tr><th>Age</th><td><%= student.getAge() %></td></tr>
        <tr><th>Section</th><td><%= student.getSection() %></td></tr>
        <tr><th>English</th><td><%= student.getEng() %></td></tr>
        <tr><th>Maths</th><td><%= student.getMaths() %></td></tr>
        <tr><th>Hindi</th><td><%= student.getHindi() %></td></tr>
        <tr><th>SST</th><td><%= student.getSst() %></td></tr>
        <tr><th>Science</th><td><%= student.getScience() %></td></tr>
        <tr><th>Total</th><td><%= student.getTotal() %></td></tr>
        <tr><th>Grade</th><td><%= student.getGrade() %></td></tr>
    </table>
<% } else { %>
    <p class="msg">No student data found.</p>
<% } %>

<p><a href="resultForm.jsp">Check Another Roll Number</a></p>
<p><a href="index.jsp">Back to Home</a></p>
</div>
</body>
</html>
