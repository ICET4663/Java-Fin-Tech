package com.app.util;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class dbconnect {
    // Reads DB configuration from src/main/resources/application.properties
    // Environment variables DB_URL, DB_USER, DB_PASSWORD take precedence when set.

    public static Connection getConnection() throws SQLException, ClassNotFoundException {
        Class.forName("com.mysql.cj.jdbc.Driver");

        Properties props = new Properties();
        try (InputStream in = dbconnect.class.getClassLoader().getResourceAsStream("application.properties")) {
            if (in != null) {
                props.load(in);
            } else {
                System.out.println("[DB ERROR] application.properties not found on classpath");
            }
        } catch (IOException e) {
            System.out.println("[DB ERROR] Failed to load application.properties: " + e.getMessage());
        }

        // Read all settings from properties file (no env var fallback to avoid configuration confusion)
        String url = props.getProperty("db.url", "jdbc:mysql://localhost:3306/fintech?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC");
        String user = props.getProperty("db.user", "root");
        String password = props.getProperty("db.password", "root");

        System.out.println("[DB] Connecting to: " + url + " as user: " + user);
        System.out.println("[DB] Using database credentials from application.properties");
        return DriverManager.getConnection(url, user, password);
    }
}