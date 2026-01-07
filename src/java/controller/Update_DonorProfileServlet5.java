/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;
import db.DBConnector;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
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
public class Update_DonorProfileServlet5 extends HttpServlet {

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(true);
        String email = (String) session.getAttribute("email");

        // Get updated values from form
        String phonenumber = request.getParameter("phonenumber");
        String district = request.getParameter("district");
        String pincode = request.getParameter("pincode");

        try {
            Connection con = DBConnector.getConnection();

            String query = "UPDATE register SET phonenumber=?, district=?, pincode=? WHERE email=?";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, phonenumber);
            ps.setString(2, district);
            ps.setString(3, pincode);
            ps.setString(4, email);

            System.out.println("Executing: " + ps);

            int i = ps.executeUpdate();
            System.out.println("Rows updated: " + i);

            if (i > 0) {
                // Refresh session values if needed
                session.setAttribute("phonenumber", phonenumber);
                session.setAttribute("district", district);
                session.setAttribute("pincode", pincode);

                // Redirect back to profile page
                response.sendRedirect("donor_profile.jsp");
            }

        } catch (SQLException e) {
            System.out.println(e);
            response.getWriter().println("Error updating profile!");
        }
    }
}
       
        
  
