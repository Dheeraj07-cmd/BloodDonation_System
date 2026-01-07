package db;

import java.sql.Connection;
import java.sql.DriverManager;
//import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/**
 *
 * @author HP
 */
public class DBConnector {

    static Connection con=null;
    static Statement st=null;
//    static ResultSet rs=null;

    static {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("Driver Loaded");

            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/blooddonation", "root", "root");
            System.out.println("Connected");

            st = con.createStatement();
        } catch (ClassNotFoundException | SQLException e) {

        }
    }

    public static Statement getStatement() {
        return st;
    }
    public static Connection getConnection() {
        return con;
    }
}
