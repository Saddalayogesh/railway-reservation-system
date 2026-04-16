<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Search Trains</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: white;
            background-image: url('https://c1.wallpaperflare.com/preview/957/184/965/india-indian-railway-station-indian-railway-railway-track.jpg'); /* Change to the actual path of your image */
            background-size: cover;
            color: #2c3e50;
            margin: 0;
            padding: 0;
            display: flex;
            flex-direction: column;
            align-items: center;
            height: 100vh; /* Ensures the full height of the viewport is used */
        }
        h2 {
            color: black;
            margin-top: 20px;
        }
        form {
            background-color: rgba(255, 255, 255, 0.8);
            padding: 20px;
            border-radius: 10px;
            margin-top: 20px;
            width: 60%;
            max-width: 400px;
            display: flex;
            flex-direction: column;
            align-items: center;
        }
        input[type="text"], input[type="submit"] {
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
            cursor: pointer;
            transition: background-color 0.3s;
        }
        input[type="submit"]:hover {
            background-color: #2ecc71;
        }
        table {
            width: 80%;
            max-width: 800px;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 10px;
        }
        th, td {
            padding: 15px;
            border: 1px solid #ddd;
            text-align: left;
        }
        th {
            background-color: #27ae60;
            color: white;
        }
        td {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <h2>Search for Trains</h2>
    <form action="TrainSearchServlet" method="get">
        <label for="source">Source:</label>
        <input type="text" id="source" name="source" required><br><br>
        
        <label for="destination">Destination:</label>
        <input type="text" id="destination" name="destination" required><br><br>
        
        <input type="submit" value="Search">
    </form>

    <%
        // Check if there are any search results to display
        String searchResults = request.getParameter("searchResults");
        if ("true".equals(searchResults)) {
    %>
            <h2 style="color: #27ae60; text-align: center; margin-top: 20px;">Available Trains</h2>
            <table style="width: 80%; margin: 20px auto; border-collapse: collapse; background-color: rgba(255, 255, 255, 0.8); border-radius: 10px;">
                <tr>
                    <th style="background-color: #27ae60; color: white; padding: 10px; border: 1px solid #ddd;">Train Number</th>
                    <th style="background-color: #27ae60; color: white; padding: 10px; border: 1px solid #ddd;">Departure</th>
                    <th style="background-color: #27ae60; color: white; padding: 10px; border: 1px solid #ddd;">Arrival</th>
                    <th style="background-color: #27ae60; color: white; padding: 10px; border: 1px solid #ddd;">Action</th>
                </tr>
                <tr>
                    <td style="padding: 10px; border: 1px solid #ddd; background-color: #f2f2f2;">12345</td>
                    <td style="padding: 10px; border: 1px solid #ddd; background-color: #f2f2f2;">2024-01-10 09:00:00</td>
                    <td style="padding: 10px; border: 1px solid #ddd; background-color: #f2f2f2;">2024-01-10 20:00:00</td>
                    <td style="padding: 10px; border: 1px solid #ddd; background-color: #f2f2f2;"><a href="booking.jsp?trainId=1" style="color: #27ae60; text-decoration: none;">Book</a></td>
                </tr>
            </table>
    <%
        }
    %>
</body>
</html>