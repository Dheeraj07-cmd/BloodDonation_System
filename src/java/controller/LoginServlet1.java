package controller;


import db.DBConnector;
import java.io.IOException;
import java.sql.Statement;
import java.sql.ResultSet;
import java.sql.SQLException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author HP
 */
public class LoginServlet1 extends HttpServlet {

    @Override
    public void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("login.html");
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String tablePass = null;
        
        HttpSession session = request.getSession(true);
        session.setAttribute("email", email);
        session.setAttribute("password", password);

//        Connection con;
        Statement st;
        ResultSet rs;
        try {
            st = DBConnector.getStatement();

            String query = "SELECT password FROM register WHERE email='" + email + "'";
            rs = st.executeQuery(query);

            if (rs.next()) {
                tablePass = rs.getString(1);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }

        if (email != null && password != null && !email.trim().equals("") && password.equals(tablePass)) {

            response.sendRedirect("donor_profile.jsp");
        } else {
            response.sendRedirect("home.html");
        }
    }

}
