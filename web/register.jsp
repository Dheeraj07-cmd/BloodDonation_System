<%-- 
    Document   : register
    Created on : 28-Sept-2025, 11:23:40 am
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport">
        <title>Register As Donor</title>
        <link rel="stylesheet" href="register.css">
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
                <a href="home.html">Home</a>
                <a href="home.html#our-mission">About Us</a>
                <a href="find_blood.html">Find Blood</a>
                <a href="register.jsp" class="active-link">Register Now</a>
                <a href="login.html" class="log-in-btn">Log In</a>
            </nav>
        </header>

        <main class="register-page">
            <section class="register-header">
                <h1>Register As Donor</h1>
            </section>

            <section class="register-form-container">
                <form method="post" action="RegisterServlet2" class="registration-form">
                    <div class="form-row">
                        <label for="name">Full Name</label>
                        <input type="text" id="first-name" name="name" placeholder="First Name" required>
                    </div>
                    <div class="form-row">
                        <label for="phonenumber">Phone Number</label>
                        <input type="tel" id="phone-number" name="phonenumber" placeholder="Number" required>
                    </div>
                    <div class="form-row">
                        <label for="email">E mail</label>
                        <input type="email" id="email" name="email" placeholder="Mail Id" required>
                    </div>
                    <div class="form-row">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" required>
                    </div>

                    <div class="form-row half-row">
                        <label for="bloodgroup">Blood Group</label>
                        <input type="text" id="blood-group" name="bloodgroup" required>
                    </div>
                    <div class="form-row">
                        <label for="district">District</label>
                        <input type="text" id="district" name="district" required>
                    </div>

                    <div class="form-row">
                        <label for="pincode">PinCode</label>
                        <input type="text" id="pincode" name="pincode" required>
                    </div>
                    
                    <div class="form-row agreement-row">
                        <input type="checkbox" id="agreement" name="agreement">
                        <label for="agreement" class="agreement-text">I confirm that the information provided above is correct, and I agree to be contacted if my blood donation is needed for emergencies.</label>
                    </div>
                    <div class="submit-row">
                        <button type="submit" class="submit-btn">
                            Submit
                            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <path d="M22 11.08V12C22 17.52 17.52 22 12 22C6.48 22 2 17.52 2 12C2 6.48 6.48 2 12 2C13.48 2 14.89 2.37 16.17 3.03" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            <path d="M22 4L12 14.01L9 11.01" stroke="white" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"/>
                            </svg>
                        </button>
                    </div>
                </form>
            </section>
        </main>
    </body>
</html>