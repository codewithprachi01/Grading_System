<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Grading System - Home</title>
    <style>
        body { font-family: Arial; background: #f7f7f7; margin:0; }
        header { background-color:#007bff; color:white; padding:20px; text-align:center; }
        .container { max-width: 800px; margin:40px auto; background:#fff; padding:30px; border-radius:8px; box-shadow:0 4px 8px rgba(0,0,0,0.1); }
        h2 { text-align:center; margin-bottom:30px; }
        .menu { display:flex; flex-direction:column; gap:15px; }
        .menu a { text-decoration:none; color:white; padding:12px 20px; border-radius:5px; text-align:center; font-weight:bold; }
        .menu a.add { background:#28a745; }       /* Green */
        .menu a.update { background:#ffc107; color:#333; }  /* Yellow */
        .menu a.delete { background:#dc3545; }    /* Red */
        .menu a.view { background:#17a2b8; }      /* Teal */
        .menu a.result { background:#6f42c1; }    /* Purple */
        .menu a.add:hover { background:#218838; }
        .menu a.update:hover { background:#e0a800; }
        .menu a.delete:hover { background:#c82333; }
        .menu a.view:hover { background:#138496; }
        .menu a.result:hover { background:#5936a2; }
    </style>
</head>
<body>
    <header>
        <h1>Grading System</h1>
    </header>
    <div class="container">
        <h2>Student Management</h2>
        <div class="menu">
            <a class="add" href="addStudent.jsp">Add Student</a>
            <a class="update" href="updateStudent.jsp">Update Student</a>
            <a class="delete" href="deleteStudent.jsp">Delete Student</a>
            <a class="view" href="viewAll">View All Students</a>
            <a class="result" href="showResult.jsp">Check Student Result</a>
        </div>
    </div>
</body>
</html>
