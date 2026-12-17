package my.edu.uitm.greencampus.config;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public final class DatabaseConnection {
    private DatabaseConnection() {
    }

    public static Connection getConnection() throws SQLException {
        Properties defaults = new Properties();
        try (InputStream input = DatabaseConnection.class.getResourceAsStream("/database.properties")) {
            if (input == null) {
                throw new SQLException("Database configuration resource is missing.");
            }
            defaults.load(input);
        } catch (IOException exception) {
            throw new SQLException("Cannot load database configuration.", exception);
        }

        String user = System.getenv("DB_USER");
        if (user == null || user.trim().isEmpty()) {
            throw new SQLException("Set DB_USER in the Tomcat process environment.");
        }

        String host = setting("DB_HOST", defaults);
        String port = setting("DB_PORT", defaults);
        String database = setting("DB_NAME", defaults);
        String password = System.getenv("DB_PASSWORD");

        Properties properties = new Properties();
        properties.setProperty("user", user);
        properties.setProperty("password", password == null ? "" : password);
        properties.setProperty("characterEncoding", "UTF-8");
        properties.setProperty("connectionTimeZone", "UTC");
        properties.setProperty("forceConnectionTimeZoneToSession", "true");
        properties.setProperty("connectTimeout", "5000");
        properties.setProperty("socketTimeout", "10000");

        // Tomcat's driver scan may run before the web application's classloader exists.
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException exception) {
            throw new SQLException("MySQL JDBC driver is missing from the application.", exception);
        }

        return DriverManager.getConnection(
                "jdbc:mysql://" + host + ":" + port + "/" + database, properties);
    }

    private static String setting(String name, Properties defaults) {
        String value = System.getenv(name);
        return value == null || value.trim().isEmpty() ? defaults.getProperty(name) : value.trim();
    }
}
