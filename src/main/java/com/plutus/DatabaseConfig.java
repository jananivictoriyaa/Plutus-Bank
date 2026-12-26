package com.plutus;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public final class DatabaseConfig {
    private static final String DEFAULT_DB_URL =
        "jdbc:h2:file:/tmp/plutus-bank;MODE=MySQL;DATABASE_TO_LOWER=TRUE";

    private DatabaseConfig() {}

    static {
        try {
            Class.forName(dbUrl().startsWith("jdbc:mysql:")
                ? "com.mysql.cj.jdbc.Driver"
                : "org.h2.Driver");
            initializeSchema();
        } catch (Exception error) {
            throw new ExceptionInInitializerError(error);
        }
    }

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(dbUrl(), dbUser(), dbPassword());
    }

    public static String getAdminEmail() {
        return env("ADMIN_EMAIL", "plutusbank@gmail.com");
    }

    public static String getAdminPassword() {
        return env("ADMIN_PASSWORD", "123456");
    }

    private static void initializeSchema() throws SQLException {
        try (Connection connection = getConnection();
             Statement statement = connection.createStatement()) {
            statement.execute("""
                CREATE TABLE IF NOT EXISTS users (
                    account_no INT PRIMARY KEY,
                    name VARCHAR(100) NOT NULL,
                    email VARCHAR(255) NOT NULL UNIQUE,
                    password VARCHAR(255) NOT NULL,
                    age INT,
                    gender VARCHAR(20),
                    minimal_balance DOUBLE DEFAULT 0,
                    balance DOUBLE DEFAULT 0
                )
                """);
            statement.execute("""
                CREATE TABLE IF NOT EXISTS loans (
                    loan_id INT AUTO_INCREMENT PRIMARY KEY,
                    account_no INT NOT NULL,
                    loan_type VARCHAR(100),
                    amount DOUBLE,
                    interest_rate DOUBLE,
                    tenure INT,
                    status VARCHAR(20),
                    applying_date DATE
                )
                """);
            statement.execute("""
                CREATE TABLE IF NOT EXISTS fund_transfer (
                    transfer_id INT AUTO_INCREMENT PRIMARY KEY,
                    sender_accno INT NOT NULL,
                    receiver_accno INT NOT NULL,
                    transfer_amt DOUBLE NOT NULL,
                    transfer_date TIMESTAMP NOT NULL
                )
                """);
        }
    }

    private static String dbUrl() {
        return env("DB_URL", DEFAULT_DB_URL);
    }

    private static String dbUser() {
        return env("DB_USER", "sa");
    }

    private static String dbPassword() {
        return env("DB_PASSWORD", "");
    }

    private static String env(String name, String fallback) {
        String value = System.getenv(name);
        return value == null || value.isBlank() ? fallback : value;
    }
}
