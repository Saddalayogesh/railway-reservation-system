<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Booking Confirmation</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 600px;
            margin: 50px auto;
            background: #ffffff;
            padding: 20px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
            border-radius: 10px;
        }
        h1 {
            text-align: center;
            color: #4CAF50;
        }
        p {
            font-size: 16px;
            line-height: 1.5;
        }
        .details {
            margin: 20px 0;
            padding: 15px;
            background: #f9f9f9;
            border: 1px solid #ddd;
            border-radius: 8px;
        }
        .details p {
            margin: 8px 0;
        }
        a {
            display: block;
            width: fit-content;
            margin: 20px auto;
            padding: 10px 20px;
            background-color: #4CAF50;
            color: #ffffff;
            text-decoration: none;
            border-radius: 5px;
            text-align: center;
        }
        a:hover {
            background-color: #45a049;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>Booking Confirmed!</h1>
        <p>Thank you for booking with us! Below are your reservation details:</p>

        <div class="details">
            <p><strong>Train ID:</strong> <%= request.getAttribute("trainId") %></p>
            <p><strong>Train Number:</strong> <%= request.getAttribute("trainNumber") %></p>
            <p><strong>Source:</strong> <%= request.getAttribute("source") %></p>
            <p><strong>Destination:</strong> <%= request.getAttribute("destination") %></p>
            <p><strong>Departure Time:</strong> <%= request.getAttribute("departureTime") %></p>
            <p><strong>Arrival Time:</strong> <%= request.getAttribute("arrivalTime") %></p>
            <p><strong>Passenger Name:</strong> <%= request.getAttribute("name") %></p>
            <p><strong>Age:</strong> <%= request.getAttribute("age") %></p>
            <p><strong>Gender:</strong> <%= request.getAttribute("gender") %></p>
            <p><strong>Number of Tickets:</strong> <%= request.getAttribute("numTickets") %></p>
            <p><strong>Total Fare:</strong> ₹<%= request.getAttribute("totalFare") %></p>
        </div>

        <a href="search.jsp">Book Another Ticket</a>
    </div>
</body>
</html>