package com.example.utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class DBC {
    Statement statement = null;
    Connection connection = null;
    public DBC() throws Exception{
        Class.forName("com.mysql.jdbc.Driver");
        connection = DriverManager.getConnection("jdbc:mysql://localhost:3306/springtest", "root", "Myh02/67");
        statement = connection.createStatement();
    }
    public Statement getStatement() {
        return statement;
    }
    public Connection getConnection() {
        return connection;
    }
}
