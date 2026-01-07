<%-- 
    Document   : donor_list
    Created on : 30-Sept-2025, 10:33:02 am
    Author     : HP
--%>
<%@page import="dao.UserDAO" %>
<%@page import="java.util.List" %>
<%@page import="dto.UserDTO" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Available Donors</title>
        <link rel="stylesheet" href="donor_list.css">
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
    </head>
    <body>

        <header class="navbar">
            <div class="logo">
                <svg width="40" height="40" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                <path d="M12 2C6.47715 2 2 6.47715 2 12C2 17.5228 6.47715 22 12 22C17.5228 22 22 17.5228 22 12C22 6.47715 17.5228 2 12 2Z" stroke="#000" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                <path d="M12 22C17.5228 22 22 17.5228 22 12C22 6.47715 17.5228 2 12 2C6.47715 2 2 6.47715 2 12C2 17.5228 6.47715 22 12 22Z" fill="white" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                <path d="M12 6L12 18" stroke="#D2042D" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                <path d="M6 12L18 12" stroke="#D2042D" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                </svg>
            </div>
            <nav class="nav-links">
                <a href="index.html">Home</a>
                <a href="index.html#our-mission">About Us</a>
                <a href="find_blood.html" class="active-link">Find Blood</a>
                <a href="register.html">Register Now</a>
                <a href="login.html" class="log-in-btn">Log In</a>
            </nav>
        </header>

        <%
            UserDAO dn = new UserDAO();
            String bloodgroup = (String) session.getAttribute("bloodgroup");
            String district = (String) session.getAttribute("district");
            List<UserDTO> donors = dn.selectAllDonor(bloodgroup, district);
        %>

        <main class="donor-list-page">
            <section class="results-header">
                <h1>Available Donors</h1>
                <p>Showing donors for <%=bloodgroup%> blood group in <%=district%></p>
            </section>

            <section class="donors-grid-container">

                <div class="donors-grid">

                    <%
                        if (donors != null && !donors.isEmpty()) {
                            for (UserDTO donor : donors) {

                    %>

                    <div class="donor-card">
                        <div class="card-header">
                            <span class="blood-group"> <%=bloodgroup%> </span>
                            <div class="donor-avatar">
                                <svg xmlns="http://www.w3.org/2000/svg" width="40" height="40" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" class="feather feather-user"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
                            </div>
                        </div>

                        <div class="card-body">
                            <h3><%=donor.getTablename()%></h3>
                            <p class="location"><%=district%>, <%=donor.getPincode()%></p>
                        </div>
                        <div class="card-footer">
                            <a href="<%=donor.getTablephonenumber()%>" class="contact-btn">Call Now</a>
                            <a href="<%=donor.getTableemail()%>" class="contact-btn">Email</a>
                        </div>
                    </div>

                    <%
                        }
                    } else {  %>
                    <h3>No Matching Donor Found</h3>
                    <%  }
                    %>


                </div>
            </section>
        </main>
    </body>
</html>