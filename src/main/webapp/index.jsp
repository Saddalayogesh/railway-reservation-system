<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Railway Reservation System</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            background-image: url('https://www.travelturtle.world/wp-content/uploads/2024/02/1-267.webp'); /* Change this to the actual path of your image */
            background-size: cover;
            color: #2c3e50;
            margin: 0;
            padding: 0;
            text-align: center;
        }
        h1 {
            color: #27ae60;
            margin-top: 50px;
        }
        a {
            color: #27ae60;
            text-decoration: none;
            margin: 0 15px;
            padding: 10px 20px;
            border: 1px solid #27ae60;
            border-radius: 5px;
            transition: background-color 0.3s, color 0.3s;
        }
        a:hover {
            background-color: #27ae60;
            color: white;
        }
        .container {
            background-color: rgba(255, 255, 255, 0.8);
            padding: 20px;
            border-radius: 10px;
            display: inline-block;
            margin-top: 150px;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Welcome to Railway Reservation System</h1>
        <a href="register.jsp">Register</a> | <a href="login.jsp">Login</a> | <a href="search.jsp">Search Trains</a>
    </div>
</body>
</html>