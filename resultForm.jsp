<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Check Student Result</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #f6d365, #fda085);
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .container {
            background: linear-gradient(145deg, #ffffff, #ffe6e6);
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0,0,0,0.2);
            width: 400px;
            text-align: center;
            transition: transform 0.3s;
        }
        .container:hover {
            transform: scale(1.03);
        }
        h2 {
            background: linear-gradient(90deg, #ff7e5f, #feb47b);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            font-size: 28px;
            margin-bottom: 25px;
        }
        input[type="text"] {
            width: 90%;
            padding: 10px;
            margin: 12px 0;
            border-radius: 8px;
            border: 1px solid #ccc;
            font-size: 16px;
        }
        input[type="submit"] {
            background: linear-gradient(90deg, #43cea2, #185a9d);
            color: white;
            border: none;
            padding: 12px 25px;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            font-weight: bold;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background: linear-gradient(90deg, #185a9d, #43cea2);
        }
        .msg {
            color: #d32f2f;
            font-weight: bold;
            margin-top: 15px;
            font-size: 16px;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            color: white;
            padding: 10px 20px;
            border-radius: 8px;
            background: linear-gradient(90deg, #f7971e, #ffd200);
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        a:hover {
            background: linear-gradient(90deg, #ffd200, #f7971e);
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Enter Roll Number to Check Result</h2>

    <form action="showResult" method="get">
        <input type="text" name="rollno" placeholder="Roll Number" required><br>
        <input type="submit" value="Show Result">
    </form>

    <% 
        String msg = (String) request.getAttribute("msg");
        if (msg != null) { 
    %>
        <p class="msg"><%= msg %></p>
    <% } %>

    <a href="index.jsp">Back to Home</a>
</div>
</body>
</html>
