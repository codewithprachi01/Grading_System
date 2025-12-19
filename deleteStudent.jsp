<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Delete Student</title>
    <style>
        body { 
            font-family: Arial, sans-serif; 
            background: linear-gradient(to right, #ffe0b2, #ffccbc); 
            margin:0; 
            padding:0;
        }
        .container { 
            max-width:400px; 
            margin:70px auto; 
            background:#fff; 
            padding:30px; 
            border-radius:15px; 
            box-shadow:0 8px 20px rgba(0,0,0,0.2); 
            text-align:center;
        }
        h2 { 
            margin-bottom:25px; 
            font-size:28px; 
            background: linear-gradient(to right, #ff6a00, #ee0979); 
            -webkit-background-clip: text; 
            -webkit-text-fill-color: transparent; 
        }
        form { 
            display:flex; 
            flex-direction:column; 
            gap:15px; 
        }
        input[type=text] { 
            padding:12px; 
            border-radius:8px; 
            border:1px solid #ccc; 
            font-size:16px;
        }
        input[type=submit] { 
            padding:12px; 
            background: linear-gradient(to right, #ff416c, #ff4b2b); 
            color:#fff; 
            border:none; 
            border-radius:8px; 
            cursor:pointer; 
            font-weight:bold; 
            font-size:16px; 
            transition: 0.3s;
        }
        input[type=submit]:hover { 
            background: linear-gradient(to right, #ff4b2b, #ff416c); 
        }
        .msg { 
            color: #00796b; 
            font-weight:bold; 
            margin-top:20px; 
            font-size:16px;
        }
        a {
            display: inline-block;
            margin-top: 20px;
            text-decoration: none;
            color: white;
            padding: 10px 20px;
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
        <h2>Delete Student</h2>
        <form action="deleteStudent" method="post">
            <input type="text" name="rollno" placeholder="Roll Number to Delete" required>
            <input type="submit" value="Delete">
        </form>
        <% if(request.getAttribute("msg") != null) { %>
            <p class="msg"><%= request.getAttribute("msg") %></p>
        <% } %>
        <a href="index.jsp">Back to Home</a>
    </div>
</body>
</html>
