package com.railway;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/railway_reservation"; // Change as needed
    private static final String USER = "root"; // Change as per your MySQL username
    private static final String PASSWORD = "Yogesh@123"; // Change as per your MySQL password

    public static Connection getConnection() throws SQLException {
    	try { Class.forName("com.mysql.cj.jdbc.Driver"); 
        }
    	 catch (ClassNotFoundException e) { 
    		 e.printStackTrace(); 
    		 } 
    	 return DriverManager.getConnection(URL, USER, PASSWORD);
    	}
}