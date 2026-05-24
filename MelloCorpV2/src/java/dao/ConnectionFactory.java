package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionFactory {
    private static String DRIVER = "com.mysql.cj.jdbc.Driver";
    private static final String URL = "jdbc:mysql://localhost:3306/mellocorp_db";
    private static final String USER = "root";
    private static final String PASS = ""; // coloque sua senha aqui

    public static Connection getConnection() throws SQLException, ClassNotFoundException{
        Class.forName(DRIVER);
        return DriverManager.getConnection(URL, USER, PASS);
    }
}