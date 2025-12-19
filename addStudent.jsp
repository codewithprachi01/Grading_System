<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: linear-gradient(to right, #f8f9fa, #e9ecef);
    margin: 0;
    padding: 0;
}
h2 {
    text-align: center;
    color: #343a40;
    margin-top: 30px;
}
form {
    width: 400px;
    margin: 30px auto;
    background: #fff;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 6px 15px rgba(0,0,0,0.1);
}
input, select {
    width: 100%;
    padding: 10px;
    margin: 8px 0;
    border: 2px solid #ced4da;
    border-radius: 6px;
    font-size: 16px;
    transition: 0.3s;
}
input:focus {
    border-color: #6c5ce7;
    box-shadow: 0 0 5px #6c5ce7;
    outline: none;
}
input[type=submit] {
    background: linear-gradient(to right, #6c5ce7, #00b894);
    color: white;
    font-weight: bold;
    border: none;
    cursor: pointer;
    transition: 0.3s;
}
input[type=submit]:hover {
    background: linear-gradient(to right, #00b894, #6c5ce7);
}
a {
    display: inline-block;
    margin-top: 15px;
    text-decoration: none;
    color: white;
    background: linear-gradient(to right, #fd79a8, #e17055);
    padding: 10px 20px;
    border-radius: 6px;
    transition: 0.3s;
}
a:hover {
    background: linear-gradient(to right, #e17055, #fd79a8);
}
p { text-align:center; }
</style>
</head>
<body>
<h2>Add Student</h2>

<% String msg = (String) request.getAttribute("msg");
   if(msg != null){ %>
   <p style="color:red;"><%= msg %></p>
<% } %>

<form action="addStudent" method="post">
    Roll No: <input type="text" name="rollNo" required><br>
    Name: <input type="text" name="name" required><br>
    Age: <input type="number" name="age" required><br>
    Section: <input type="text" name="section" required><br>
    English: <input type="number" name="eng" required><br>
    Maths: <input type="number" name="maths" required><br>
    Hindi: <input type="number" name="hindi" required><br>
    SST: <input type="number" name="sst" required><br>
    Science: <input type="number" name="science" required><br>
    <input type="submit" value="Add Student">
</form>

<p><a href="index.jsp">Back to Home</a></p>
</body>
</html>
