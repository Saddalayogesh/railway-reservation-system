package com.railway;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/ConfirmBookingServlet")
public class ConfirmBookingServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Retrieve form parameters
        int trainId = Integer.parseInt(request.getParameter("trainId"));
        String name = request.getParameter("name");
        int age = Integer.parseInt(request.getParameter("age"));
        String gender = request.getParameter("gender");
        int numTickets = Integer.parseInt(request.getParameter("numTickets"));

        // Initialize train details
        String trainNumber = "";
        String source = "";
        String destination = "";
        String departureTime = "";
        String arrivalTime = "";
        int farePerTicket = 0;

        try (Connection conn = DBConnection.getConnection()) {
            // Fetch train details from the database
            String sql = "SELECT * FROM trains WHERE id = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, trainId);
            ResultSet rs = stmt.executeQuery();

            if (rs.next()) {
                trainNumber = rs.getString("train_number");
                source = rs.getString("source");
                destination = rs.getString("destination");
                departureTime = rs.getString("departure_time");
                arrivalTime = rs.getString("arrival_time");
                farePerTicket = 500; // Example fare per ticket; adjust as needed
            } else {
                // Handle case where train ID is invalid
                request.setAttribute("errorMessage", "Invalid Train ID.");
                request.getRequestDispatcher("error.jsp").forward(request, response);
                return;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Database error occurred.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
            return;
        }

        // Calculate total fare
        int totalFare = numTickets * farePerTicket;

        // Set attributes to forward to JSP
        request.setAttribute("trainId", trainId);
        request.setAttribute("trainNumber", trainNumber);
        request.setAttribute("source", source);
        request.setAttribute("destination", destination);
        request.setAttribute("departureTime", departureTime);
        request.setAttribute("arrivalTime", arrivalTime);
        request.setAttribute("name", name);
        request.setAttribute("age", age);
        request.setAttribute("gender", gender);
        request.setAttribute("numTickets", numTickets);
        request.setAttribute("totalFare", totalFare);

        // Forward to the bookingConfirmation.jsp
        request.getRequestDispatcher("bookingconfirmed.jsp").forward(request, response);
    }
}