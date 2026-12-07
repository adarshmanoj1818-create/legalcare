<%-- 
    Document   : Login
    Created on : 30 Dec, 2024, 2:53:15 PM
    Author     : Progressive
--%>
<jsp:include page="Head.jsp" />
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Login</title>
        <%
            if (request.getParameter("btnSubmit") != null) {
                String email = request.getParameter("txtEmail");
                String password = request.getParameter("txtPassword");

                String selectAdmin = "select * from tbl_admin where admin_email = '" + email + "' and admin_password = '" + password + "'";
                ResultSet rsAdmin = con.selectCommand(selectAdmin);
                String selectUser = "select * from tbl_user where user_email = '" + email + "' and user_password = '" + password + "'";
                ResultSet rsUser = con.selectCommand(selectUser);
                String selectHeadAssociate = "select * from tbl_head_associate where head_associate_email = '" + email + "' and head_aasociate_password = '" + password + "'";
                ResultSet rsHead = con.selectCommand(selectHeadAssociate);
                String selectAssociate = "select * from tbl_associate where associate_email = '" + email + "' and associate_password = '" + password + "'";
                ResultSet rsAssociate = con.selectCommand(selectAssociate);
                String selectLegalpool = "select * from tbl_legalpool where legalpool_email = '" + email + "' and legalpool_password    = '" + password + "'";
                ResultSet rsLegalpool = con.selectCommand(selectLegalpool);

                if (rsAdmin.next()) {
                    session.setAttribute("aid", rsAdmin.getString("admin_id"));
                    session.setAttribute("aname", rsAdmin.getString("admin_name"));
                    response.sendRedirect("../Admin/Dashboard.jsp");
                } else if (rsUser.next()) {
                    session.setAttribute("uid", rsUser.getString("user_id"));
                    session.setAttribute("uname", rsUser.getString("user_name"));
                    response.sendRedirect("../User/HomePage.jsp");
                } else if (rsHead.next()) {
                    session.setAttribute("hid", rsHead.getString("head_associate_id"));
                    session.setAttribute("hname", rsHead.getString("head_associate_name"));
                    response.sendRedirect("../HeadAssociate/HomePage.jsp");
                } else if (rsAssociate.next()) {
                    session.setAttribute("asid", rsAssociate.getString("associate_id"));
                    session.setAttribute("asname", rsAssociate.getString("associate_name"));
                    response.sendRedirect("../Associate/HomePage.jsp");
                } else if (rsLegalpool.next()) {
                    session.setAttribute("lid", rsLegalpool.getString("legalpool_id"));
                    session.setAttribute("lname", rsLegalpool.getString("legalpool_name"));
                    response.sendRedirect("../InformationprocurementConsortium/HomePage.jsp");
                }
            }
        %>

        <style>
            body{

                background: #A4B2BF;

            }
            html {
                height: 100%;
            }

            .login-box {
                position: absolute;
                top: 50%;
                left: 50%;
                width: 400px;
                padding: 40px;
                transform: translate(-50%, -50%);
                background: rgba(0,0,0,.5);
                box-sizing: border-box;
                box-shadow: 0 15px 25px rgba(0,0,0,.6);
                border-radius: 10px;
            }

            .login-box h2 {
                margin: 0 0 30px;
                padding: 0;
                color: #fff;
                text-align: center;
            }

            .login-box .user-box {
                position: relative;
            }

            .login-box .user-box input {
                width: 100%;
                padding: 10px 0;
                font-size: 16px;
                color: #fff;
                margin-bottom: 30px;
                border: none;
                border-bottom: 1px solid #fff;
                outline: none;
                background: transparent;
            }
            .login-box .user-box label {
                position: absolute;
                top:0;
                left: 0;
                padding: 10px 0;
                font-size: 16px;
                color: #fff;
                pointer-events: none;
                transition: .5s;
            }

            .login-box .user-box input:focus ~ label,
            .login-box .user-box input:valid ~ label {
                top: -20px;
                left: 0;
                color: #03e9f4;
                font-size: 12px;
            }

            .login-box form a {
                position: relative;
                display: inline-block;
                padding: 10px 20px;
                color: #03e9f4;
                font-size: 16px;
                text-decoration: none;
                text-transform: uppercase;
                overflow: hidden;
                transition: .5s;
                margin-top: 40px;
                letter-spacing: 4px
            }

            .login-box form input[type="submit"],
            .login-box form input[type="reset"] {
                background: #03e9f4;
                border: none;
                padding: 10px 20px;
                font-size: 16px;
                color: #fff;
                cursor: pointer;
                transition: 0.3s;
                border-radius: 5px;
            }

            .login-box form input[type="submit"]:hover,
            .login-box form input[type="reset"]:hover {
                background: #029dbb;
            }


            .navbar {
                background-color: blac;
                overflow: hidden;
                position: relative;
                width: 100%;
                padding: 10px 0;
                text-align: center;
            }

            .navbar ul {
                list-style: none;
                padding: 0;
                margin: 0;
            }

            .navbar ul li {
                display: inline;
                margin-right: 20px;
            }

            .navbar ul li a {
                color: black;
                text-decoration: none;
                font-size: 18px;
                padding: 10px 15px;
            }

            .navbar ul li a:hover {
                background-color: #555;
                border-radius: 5px;
            }
            /* ... (keeping your existing styles) ... */

            .error {
                color: #ff0000;
                font-size: 12px;
                margin-top: -20px;
                margin-bottom: 20px;
                display: none;
            }
        </style>
    </head>
    <body>
        <div class="login-box">
            <h2>Login</h2>
            <form method="post" onsubmit="return validateForm()">
                <div class="user-box">
                    <input type="email" name="txtEmail" id="txtEmail" required/>
                    <label>Email</label>
                    <span id="emailError" class="error">Please enter a valid email address</span>
                </div>
                <div class="user-box">
                    <input type="password" name="txtPassword" id="txtPassword" required/>      
                    <label>Password</label>
                    <span id="passwordError" class="error">Password must be at least 6 characters long</span>
                </div>
                <div class="user-box">
                    <input type="submit" name="btnSubmit" id="btnSubmit" value="Login"/>      
                </div>
            </form>
        </div>

        <script>
                    function validateForm() {
                    let isValid = true;
                            const email = document.getElementById("txtEmail").value;
                            const password = document.getElementById("txtPassword").value;
                            const emailError = document.getElementById("emailError");
                            const passwordError = document.getElementById("passwordError");
                            // Reset error messages
                            emailError.style.display = "none";
                            passwordError.style.display = "none";
                            // Email validation
                            const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                            if (!emailPattern.test(email)) {
                    emailError.style.display = "block";
                            isValid = false;
                    }

                    // Password validation
                    if (password.length < 6) {
                    passwordError.style.display = "block";
                            isValid = false;
                    }

                    return isValid;
                    }

            // Real-time validation
            document.getElementById("txtEmail").addEventListener("input", function() {
            const email = this.value;
                    const emailError = document.getElementById("emailError");
                    const emailPattern = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
                    if (email && !emailPattern.test(email)) {
            emailError.style.display = "block";
            } else {
            emailError.style.display = "none";
            }
            });
                    document.getElementById("txtPassword").addEventListener("input", function() {
            const password = this.value;
                    const passwordError = document.getElementById("passwordError");
                    if (password && password.length < 6) {
            passwordError.style.display = "block";
            } else {
            passwordError.style.display = "none";
            }
            });
        </script>
    </body>
</html>