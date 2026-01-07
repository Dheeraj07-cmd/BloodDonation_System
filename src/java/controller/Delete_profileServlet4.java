package controller;


import db.DBConnector;
import java.io.IOException;
import java.sql.SQLException;
import java.sql.Statement;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

/**
 *
 * @author HP
 */
public class Delete_profileServlet4 extends HttpServlet {

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        Statement st;
        HttpSession session = request.getSession(true);
        String email = (String) session.getAttribute("email");

        try {
            st = DBConnector.getStatement();
            String query = "DELETE FROM register WHERE email='" + email + "'";
            System.out.println(query);
            int i = st.executeUpdate(query);
            System.out.println(i);
            if (i > 0) {
                response.sendRedirect("home.html");
            }

        } catch (SQLException e) {
            System.out.println(e);
        }
    }
}
