package com.project;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBTest {

    public static void main(String[] args) {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/billsplit?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                "root",
                "152006"
            );

            if (con != null) {
                System.out.println("✔ Database Connected Successfully!");
            }

        } catch (Exception e) {
            System.out.println("❌ Connection Failed");
            e.printStackTrace();
        }
    }
}
