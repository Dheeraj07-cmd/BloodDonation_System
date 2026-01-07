package controller;

import db.DBConnector;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegisterServlet2 extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("register.jsp");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String pincode = request.getParameter("pincode");
        String bloodgroup = request.getParameter("bloodgroup");
        String phonenumber = request.getParameter("phonenumber");
        String district = request.getParameter("district");

        Statement st;

        try {
            st=DBConnector.getStatement();

            String query = "INSERT INTO register VALUES('" + name + "','" + email + "','" + password + "','" + pincode + "','" + bloodgroup + "','" + phonenumber + "','" + district + "');";
            System.out.print(query);
            int i = st.executeUpdate(query);

            if (i > 0 && !name.trim().equals("") && !email.isEmpty() && !bloodgroup.isEmpty() && !pincode.isEmpty()&& !phonenumber.isEmpty() && !password.isEmpty()) {
                System.out.print(i);
                response.sendRedirect("login.html");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
    }
}
    
