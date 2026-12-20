
package com.DB;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

    public static Connection getConn() {

        Connection conn = null;

        try {
            // Load MySQL Driver
            Class.forName("com.mysql.cj.jdbc.Driver");

            // Establish Database Connection
            conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/ebook-app",
                    "root",
                    "cscorner"
            );

            System.out.println("Database Connected Successfully!");

        } catch (Exception e) {
            e.printStackTrace();
        }

        return conn;
    }
}
