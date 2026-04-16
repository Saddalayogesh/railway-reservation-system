<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.railway.DBConnection" %>
<%@ page import="java.sql.*" %>
<%
    // Initialize variables
    String trainIdParam = request.getParameter("trainId");
    int trainId = 0;
    String trainNumber = "";
    String source = "";
    String destination = "";
    String departureTime = "";
    String errorMessage = "";

    try {
        if (trainIdParam != null && !trainIdParam.isEmpty()) {
            trainId = Integer.parseInt(trainIdParam);
        } else {
            throw new NumberFormatException("trainId is missing or empty");
        }

        // Fetch train details from the database using the correct column names
        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM trains WHERE id = ?";  // Using 'id' as the correct column
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, trainId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                trainNumber = rs.getString("train_number");  // Correct column name 'train_number'
                source = rs.getString("source");  // Correct column name 'source'
                destination = rs.getString("destination");  // Correct column name 'destination'
                departureTime = rs.getString("departure_time");  // Correct column name 'departure_time'
            } else {
                errorMessage = "Train not found for the provided ID.";
            }
        } catch (SQLException e) {
            errorMessage = "Database error: " + e.getMessage();
            e.printStackTrace();
        }
    } catch (NumberFormatException e) {
        errorMessage = "Invalid or missing train ID.";
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Train Booking</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            background-image: url('https://t4.ftcdn.net/jpg/08/90/82/87/360_F_890828748_9hneWabQZJvwLlU3XFaq1nSVkWsGlMmm.jpg'); /* Change to the actual path of your image */
            background-size: cover;
            color: #2c3e50;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* Ensures the full height of the viewport is used */
        }
        .content {
            background-color: rgba(255, 255, 255, 0.8);
            padding: 20px;
            border-radius: 10px;
            display: flex;
            justify-content: space-between;
            width: 80%;
            max-width: 800px;
        }
        .details {
            width: 45%;
            margin-top:17%;
            margin-left:5%;
        }
        .form {
            width: 45%;
        }
        h1{
        	color:black;
        }
        
        h1, h2 {
            color: #27ae60;
        }
        input[type="text"], input[type="number"], select {
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            width: 100%; /* Full width of the form */
            font-size: 14px; /* Reduced font size */
        }
        input[type="submit"] {
            background-color: #27ae60;
            color: white;
            padding: 10px 20px; /* Reduced padding */
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size: 14px; /* Reduced font size */
        }
        input[type="submit"]:hover {
            background-color: #2ecc71;
        }
        p {
            margin: 5px 0;
        }
    </style>
</head>
<body>
    
    <div class="content">
        <% if (!errorMessage.isEmpty()) { %>
            <h3 style="color: red;"><%= errorMessage %></h3>
        <% } else { %>
            <div class="details">
                <h2>Train Details</h2>
                <p><strong>Train ID:</strong> <%= trainId %></p>
                <p><strong>Train Number:</strong> <%= trainNumber %></p>
                <p><strong>Source:</strong> <%= source %></p>
                <p><strong>Destination:</strong> <%= destination %></p>
                <p><strong>Departure Time:</strong> <%= departureTime %></p>
            </div>

            <div class="form">
                <h2>Book Your Ticket</h2>
                <form action="ConfirmBookingServlet" method="post">
                    <input type="hidden" name="trainId" value="<%= trainId %>">
                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" required><br><br>
                    <label for="age">Age:</label>
                    <input type="number" id="age" name="age" required><br><br>
                    <label for="gender">Gender:</label>
                    <select id="gender" name="gender" required>
                        <option value="Male">Male</option>
                        <option value="Female">Female</option>
                        <option value="Other">Other</option>
                    </select><br><br>
                    <label for="numTickets">Number of Tickets:</label>
                    <input type="number" id="numTickets" name="numTickets" min="1" required><br><br>
                    <input type="submit" value="Book Now">
                </form>
            </div>
        <% } %>
    </div>
</body>
</html>