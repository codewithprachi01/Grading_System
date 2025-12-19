<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.project.entity.Student" %>
<%
    Student s = (Student) request.getAttribute("studentObj");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>
    <style>
        body { font-family: Arial; background: #e0f7fa; margin:0; padding:0; }
        .container { max-width:600px; margin:70px auto; background:#fff; padding:30px; border-radius:15px; box-shadow:0 8px 20px rgba(0,0,0,0.2); text-align:center; }
        h2 { margin-bottom:25px; font-size:28px; background: linear-gradient(to right, #11998e, #38ef7d); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        form { display:flex; flex-direction:column; gap:15px; }
        input[type=text], input[type=number] { padding:12px; border-radius:8px; border:1px solid #ccc; font-size:16px; }
        input[type=submit] { padding:12px; background: linear-gradient(to right, #ff5f6d, #ffc371); color:#fff; border:none; border-radius:8px; cursor:pointer; font-weight:bold; font-size:16px; transition:0.3s; }
        input[type=submit]:hover { background: linear-gradient(to right, #ffc371, #ff5f6d); }
        .msg { color:#d32f2f; font-weight:bold; margin-top:20px; font-size:16px; }
        a { display:inline-block; margin-top:20px; text-decoration:none; color:white; padding:10px 20px; border-radius:8px; background:#42a5f5; font-weight:bold; transition:0.3s; }
        a:hover { background:#478ed1; }
    </style>
</head>
<body>
<div class="container">
    <h2>Update Student</h2>
    <form action="updateStudent" method="post">
        <!-- Roll number input editable if studentObj is null, otherwise readonly -->
        <input type="text" name="rollno" placeholder="Roll Number" 
               value="<%= s != null ? s.getRollno() : "" %>" 
               <%= (s != null ? "readonly" : "") %> >

        <input type="text" name="name" placeholder="Name" value="<%= s != null ? s.getName() : "" %>">
        <input type="number" name="age" placeholder="Age" value="<%= s != null ? s.getAge() : "" %>">
        <input type="text" name="section" placeholder="Section" value="<%= s != null ? s.getSection() : "" %>">
        <input type="number" name="english" placeholder="English Marks" value="<%= s != null ? s.getEng() : "" %>">
        <input type="number" name="maths" placeholder="Maths Marks" value="<%= s != null ? s.getMaths() : "" %>">
        <input type="number" name="hindi" placeholder="Hindi Marks" value="<%= s != null ? s.getHindi() : "" %>">
        <input type="number" name="sst" placeholder="SST Marks" value="<%= s != null ? s.getSst() : "" %>">
        <input type="number" name="science" placeholder="Science Marks" value="<%= s != null ? s.getScience() : "" %>">
        <input type="submit" value="Update">
    </form>

    <% if(request.getAttribute("msg") != null) { %>
        <p class="msg"><%= request.getAttribute("msg") %></p>
    <% } %>

    <a href="index.jsp">Back to Home</a>
</div>
</body>
</html>
