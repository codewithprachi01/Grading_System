<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.*, com.project.entity.Student" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>All Students</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(to right, #f0f2f5, #e0f7fa);
        margin: 0;
        padding: 0;
    }
    .container {
        max-width: 1000px;
        margin: 50px auto;
        background: white;
        padding: 30px;
        border-radius: 15px;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        text-align: center;
    }
    h2 {
        font-size: 28px;
        margin-bottom: 25px;
        background: linear-gradient(to right, #11998e, #38ef7d);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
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
        text-align: center;
    }
    th {
        background: linear-gradient(to right, #ff5f6d, #ffc371);
        color: white;
    }
    tr:nth-child(even) {
        background: #f9f9f9;
    }
    tr:hover {
        background: #ffe0b2;
    }
    .grade-A { background-color: #4caf50; color: white; font-weight: bold; }
    .grade-B { background-color: #8bc34a; color: white; font-weight: bold; }
    .grade-C { background-color: #ffeb3b; color: #333; font-weight: bold; }
    .grade-D { background-color: #ff9800; color: white; font-weight: bold; }
    .grade-F { background-color: #f44336; color: white; font-weight: bold; }
    .msg {
        color: #d32f2f;
        font-weight: bold;
        margin-top: 20px;
    }
    a {
        display: inline-block;
        margin-top: 25px;
        text-decoration: none;
        color: white;
        padding: 12px 25px;
        border-radius: 8px;
        background: linear-gradient(to right, #42a5f5, #478ed1);
        font-weight: bold;
        transition: 0.3s;
    }
    a:hover {
        background: linear-gradient(to right, #478ed1, #42a5f5);
    }
</style>
</head>
<body>
<div class="container">
<h2>All Students</h2>
<%
    List<Student> list = (List<Student>) request.getAttribute("students");
    if(list != null && !list.isEmpty()){
%>
<table>
<tr>
<th>Roll</th><th>Name</th><th>Age</th><th>Section</th>
<th>English</th><th>Maths</th><th>Hindi</th><th>SST</th><th>Science</th>
<th>Total</th><th>Grade</th>
</tr>
<% for(Student s : list){ 
    String gradeClass = "grade-" + s.getGrade().toUpperCase(); 
%>
<tr>
<td><%= s.getRollno() %></td>
<td><%= s.getName() %></td>
<td><%= s.getAge() %></td>
<td><%= s.getSection() %></td>
<td><%= s.getEng() %></td>
<td><%= s.getMaths() %></td>
<td><%= s.getHindi() %></td>
<td><%= s.getSst() %></td>
<td><%= s.getScience() %></td>
<td><%= s.getTotal() %></td>
<td class="<%= gradeClass %>"><%= s.getGrade() %></td>
</tr>
<% } %>
</table>
<% } else { %>
<p class="msg">No students found</p>
<% } %>

<a href="index.jsp">Back to Home</a>
</div>
</body>
</html>
