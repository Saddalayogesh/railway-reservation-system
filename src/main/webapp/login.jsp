<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            background-image: url('https://c4.wallpaperflare.com/wallpaper/9/859/737/train-canada-landscape-mountains-wallpaper-preview.jpg'); /* Change to the actual path of your image */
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
        input[type="text"], input[type="password"] {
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
            color: #27ae60;
            text-decoration: none;
            margin-top: 20px;
        }
        p {
            color: red;
        }
        .container {
            text-align: center;
            background-color: rgba(255, 255, 255, 0.8);
            padding: 20px;
            border-radius: 10px;
            display: inline-block;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Login</h2>
        <form action="LoginServlet" method="post">
            Username: <input type="text" name="username" required><br>
            Password: <input type="password" name="password" required autocomplete="off"><br>
            <input type="submit" value="Login">
        </form>
        <a href="register.jsp">Don't have an account? Register here</a>
        
        <% 
            String error = request.getParameter("error");
            if (error != null) { 
        %>
            <p>
                <% 
                    if ("emptyFields".equals(error)) {
                        out.print("Please fill out all fields.");
                    } else if ("invalidCredentials".equals(error)) {
                        out.print("Invalid username or password.");
                    } else if ("serverError".equals(error)) {
                        out.print("An internal server error occurred. Please try again later.");
                    } else {
                        out.print("Unknown error. Please try again.");
                    }
                %>
            </p>
        <% } %>
    </div>
</body>
</html>