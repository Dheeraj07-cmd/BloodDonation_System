<%-- 
    Document   : donor_profile
    Created on : 30-Sept-2025, 10:51:23 am
    Author     : HP
--%>

<%@page import="java.sql.Statement"%>
<%@page import="db.DBConnector" 
        import="java.sql.ResultSet"
        import="java.sql.SQLException"
        import="java.sql.Statement"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="en">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">   
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Donor Profile</title>
        <link rel="stylesheet" href="donor_profile.css">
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
                <a href="register.jsp">Register Now</a>
                <a href="logout.jsp" class="active-link log-in-btn">Log Out</a>
            </nav>
        </header>

        <% String tablename = null;
            String tablephonenumber = null;
            String tablebloodgroup = null;
            String tabledistrict = null;
            String tablepincode = null;

            String email = (String) session.getAttribute("email");
            Statement st;
            ResultSet rs;
            try {
                st = DBConnector.getStatement();

                String query = "SELECT name,pincode,bloodgroup,phonenumber,district FROM register WHERE email='" + email + "'";
                rs = st.executeQuery(query);

                while (rs.next()) {
                    tablename = rs.getString(1);
                    tablepincode = rs.getString(2);
                    tablebloodgroup = rs.getString(3);
                    tablephonenumber = rs.getString(4);
                    tabledistrict = rs.getString(5);
                    System.out.println(tablename + " " + tablepincode + " " + tablebloodgroup + " " + tablephonenumber + " " + tabledistrict);
                }
            } catch (SQLException e) {
                System.out.println(e);
            }%>

        <main class="donor-profile-page">
            <div class="profile-card">
                <h2>My Donor Profile</h2>
                <div class="details-table">
                    <div class="detail-row">
                        <span class="detail-label">Full Name</span>
                        <span class="detail-value"><%=tablename%></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Phone Number</span>
                        <span class="detail-value" id="phone-text"><%=tablephonenumber%></span>
                        <input type="text" id="phone-input" class="detail-input" style="display:none;" value="<%=tablephonenumber%>">
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Email</span>
                        <span class="detail-value"><%=session.getAttribute("email")%></span>
                    </div>
                    <div class="detail-row">
                        <span class="detail-label">Blood Group</span>
                        <span class="detail-value"><%=tablebloodgroup%></span>
                    </div>

                    <div class="detail-row">
                        <span class="detail-label">Address</span>
                        <span class="detail-value" id="address-text"><%=tabledistrict%>, <%=tablepincode%></span>
                        <input type="text" id="district-input" class="detail-input" style="display:none;" value="<%=tabledistrict%>">
                        <input type="text" id="pincode-input" class="detail-input" style="display:none;" value="<%=tablepincode%>">
                    </div>

                </div>

                <!-- Buttons -->
                <div class="btn-group">
                    <button id="edit-btn" class="edit-btn">Edit Profile</button>

                    <form method="post" action="Update_DonorProfileServlet5" id="save-form" style="display:none;">
                        <input type="hidden" name="email" value="<%=email%>">
                        <input type="hidden" name="phonenumber" id="save-phone">
                        <input type="hidden" name="district" id="save-district">
                        <input type="hidden" name="pincode" id="save-pincode">
                        <button type="submit" class="save-btn">Save Changes</button>
                    </form>

                    <button id="delete-account-btn" class="delete-btn">Delete Account</button>
                </div>
            </div>

        </main>

        <!-- Confirmation Modal -->
        <div id="delete-modal" class="modal-overlay hidden">
            <div class="modal-content">

                <h3>Confirm Deletion</h3>
                <p>Are you sure you want to delete your account? This action cannot be undone.</p>
                <div class="modal-actions">             
                    <button id="cancel-delete-btn" class="modal-btn cancel">Cancel</button>
                    <form method="post" action="Delete_profileServlet4" >
                        <button type="submit" id="confirm-delete-btn" class="modal-btn confirm">Confirm</button>
                    </form>

                </div>
            </div>
        </div>

        <script>
            const deleteButton = document.getElementById('delete-account-btn');
            const modal = document.getElementById('delete-modal');
            const cancelButton = document.getElementById('cancel-delete-btn');
            const confirmButton = document.getElementById('confirm-delete-btn');

            deleteButton.addEventListener('click', () => {
                modal.classList.remove('hidden');
            });

            cancelButton.addEventListener('click', () => {
                modal.classList.add('hidden');
            });

            confirmButton.addEventListener('click', () => {
                alert("Your account has been deleted.");
            });

            const editBtn = document.getElementById("edit-btn");
            const phoneText = document.getElementById("phone-text");
            const phoneInput = document.getElementById("phone-input");

            const addressText = document.getElementById("address-text");
            const districtInput = document.getElementById("district-input");
            const pincodeInput = document.getElementById("pincode-input");

            const saveForm = document.getElementById("save-form");
            const savePhone = document.getElementById("save-phone");
            const saveDistrict = document.getElementById("save-district");
            const savePincode = document.getElementById("save-pincode");

            editBtn.addEventListener("click", () => {
                phoneText.style.display = "none";
                phoneInput.style.display = "block";

                addressText.style.display = "none";
                districtInput.style.display = "block";
                pincodeInput.style.display = "block";

                saveForm.style.display = "block";
            });

            saveForm.addEventListener("submit", () => {
                savePhone.value = phoneInput.value;
                saveDistrict.value = districtInput.value;
                savePincode.value = pincodeInput.value;
            });

        </script>
    </body>
</html>

