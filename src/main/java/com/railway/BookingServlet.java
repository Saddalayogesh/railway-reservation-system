package com.railway;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int userId = Integer.parseInt(request.getParameter("userId")); // Assume userId is passed from session or form
        int trainId = Integer.parseInt(request.getParameter("trainId"));
        int numberOfTickets = Integer.parseInt(request.getParameter("numberOfTickets"));

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "INSERT INTO bookings (user_id, train_id, number_of_tickets) VALUES (?, ?, ?)";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setInt(1, userId);
            stmt.setInt(2, trainId);
            stmt.setInt(3, numberOfTickets);
            stmt.executeUpdate();

            response.sendRedirect("success.jsp"); // Redirect to a success page
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Booking error");
        }
    }
}