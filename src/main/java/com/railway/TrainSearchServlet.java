package com.railway;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/TrainSearchServlet")
public class TrainSearchServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");

        response.setContentType("text/html;charset=UTF-8");
        PrintWriter out = response.getWriter();

        out.println("<html>");
        out.println("<head><title>Available Trains</title>");
        out.println("<style>");
        out.println("body { font-family: Arial, sans-serif; background-color: white; background-image: url('https://www.telegraph.co.uk/content/dam/travel/2023/03/10/TELEMMGLPICT000328038771_trans_NvBQzQNjv4BqqVzuuqpFlyLIwiB6NTmJwSX5rhseiWKOo9p9OQ-ymek.jpeg?imwidth=680'); background-size: cover; color: #2c3e50; margin: 0; padding: 0; display: flex; flex-direction: column; align-items: center; height: 100vh; }");
        out.println("h2 { color: #27ae60; margin-top: 20px; }");
        out.println("table { width: 80%; margin: 20px auto; border-collapse: collapse; background-color: rgba(255, 255, 255, 0.8); border-radius: 10px; }");
        out.println("th, td { padding: 15px; border: 1px solid #ddd; text-align: left; }");
        out.println("th { background-color: #27ae60; color: white; }");
        out.println("td { background-color: #f2f2f2; }");
        out.println("a { color: #27ae60; text-decoration: none; }");
        out.println("</style></head>");
        out.println("<body>");
        out.println("<h2>Available Trains</h2>");
        out.println("<table><tr><th>Train Number</th><th>Departure</th><th>Arrival</th><th>Action</th></tr>");

        try (Connection conn = DBConnection.getConnection()) {
            String sql = "SELECT * FROM trains WHERE source = ? AND destination = ?";
            PreparedStatement stmt = conn.prepareStatement(sql);
            stmt.setString(1, source);
            stmt.setString(2, destination);
            ResultSet rs = stmt.executeQuery();

            while (rs.next()) {
                out.println("<tr><td>" + rs.getString("train_number") + "</td><td>" + rs.getString("departure_time") + "</td><td>" + rs.getString("arrival_time") + "</td>");
                out.println("<td><a href='booking.jsp?trainId=" + rs.getInt("id") + "'>Book</a></td></tr>");
            }
        } catch (Exception e) {
            e.printStackTrace();
            out.println("<tr><td colspan='4'>Error retrieving train data.</td></tr>");
        }

        out.println("</table>");
        out.println("</body>");
        out.println("</html>");
    }
}