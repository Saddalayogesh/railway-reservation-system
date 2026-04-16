<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            background-image: url('https://media.istockphoto.com/id/1130526452/photo/sunrise-and-train-journey.jpg?s=612x612&w=0&k=20&c=vFRpfL3aSgcI2JzvyAMpL9HzULWWC-v6dWIc_6L7fiM='); /* Change to the actual path of your image */
            background-size: cover;
            color: #2c3e50;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* Ensures the full height of the viewport is used */
        }
        h2 {
            color: black;
            margin-bottom: 20px;
        }
        form {
            background-color: rgba(255, 255, 255, 0.8);
            padding: 20px;
            border-radius: 10px;
            display: flex;
            flex-direction: column;
            align-items: center;
            width: 300px; /* Set a fixed width for the form */
        }
        input[type="text"], input[type="password"], input[type="email"] {
            padding: 15px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            width: 100%; /* Full width of the form */
            font-size: 16px; /* Increased font size */
        }
        input[type="submit"] {
            background-color: #27ae60;
            color: white;
            padding: 15px 30px; /* Increased padding */
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size: 16px; /* Increased font size */
        }
        input[type="submit"]:hover {
            background-color: #2ecc71;
        }
        a {
            color: black;
            text-decoration: none;
            margin-top: 50px;
            font-size:20px;
            
        }
        .container {
            text-align: center;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Register</h2>
        <form action="RegisterServlet" method="post">
            Username: <input type="text" name="username" required><br>
            Password: <input type="password" name="password" required><br>
            Email: <input type="email" name="email" required><br>
            <input type="submit" value="Register">
        </form>
        <a href="login.jsp">Already have an account? Login here</a>
    </div>
</body>
</html>