package controller;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


public class FindBloodServlet3 extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect("find_blood.html");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String bloodgroup = request.getParameter("bloodgroup");
//        String pincode = request.getParameter("pincode");
        String district = request.getParameter("district");

        HttpSession session = request.getSession(true);
        session.setAttribute("bloodgroup", bloodgroup);
        session.setAttribute("district", district);

        response.sendRedirect("donor_list.jsp");
    }
}
