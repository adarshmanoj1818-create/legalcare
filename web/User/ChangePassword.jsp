<%-- 
    Document   : Password
    Created on : 30 Dec, 2024, 3:39:31 PM
    Author     : Jyothi
--%>
<%@ include file="Head.jsp" %> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Change Password</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
        <style>
            body {
                background: linear-gradient(135deg, #1e3c72, #2a5298);
                font-family: 'Poppins', sans-serif;
                margin: 0;
                padding: 0;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
            }
            .password-container {
                width: 90%;
                max-width: 600px;
                padding: 40px;
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                border-radius: 20px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
                margin: 50px auto;
                animation: fadeIn 0.8s ease-in-out;
            }
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            .password-container h1 {
                color: #fff;
                font-size: 32px;
                font-weight: 600;
                text-align: center;
                margin-bottom: 30px;
                letter-spacing: 2px;
                text-transform: uppercase;
                background: linear-gradient(90deg, #03e9f4, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            .password-form {
                display: flex;
                flex-direction: column;
                gap: 20px;
            }
            .form-group {
                position: relative;
                display: flex;
                flex-direction: column;
                gap: 8px;
            }
            .form-group label {
                color: #03e9f4;
                font-weight: 600;
                font-size: 16px;
            }
            .form-group input {
                padding: 12px 40px 12px 12px; /* Adjusted padding for toggle icon */
                font-size: 16px;
                font-weight: 400;
                letter-spacing: 1px; /* Adds spacing between characters */
                color: #e0e0e0; /* Softer white for better contrast */
                background: rgba(255, 255, 255, 0.05);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 10px;
                outline: none;
                transition: all 0.3s ease;
            }
            .form-group input:focus {
                border-color: #03e9f4;
                background: rgba(255, 255, 255, 0.1);
                box-shadow: 0 0 10px rgba(3, 233, 244, 0.5);
            }
            .form-group input::placeholder {
                color: rgba(255, 255, 255, 0.5); /* Subtle placeholder color */
                font-style: italic;
                letter-spacing: 0.5px;
            }
            .form-group input[readonly] {
                background: rgba(255, 255, 255, 0.02);
                color: #b0b0b0; /* Dimmed text for readonly field */
                cursor: not-allowed;
            }
            .toggle-password {
                position: absolute;
                right: 12px;
                top: 70%;
                transform: translateY(-50%);
                color: #03e9f4;
                cursor: pointer;
                font-size: 14px;
                user-select: none;
            }
            .form-buttons {
                display: flex;
                justify-content: center;
                gap: 20px;
                margin-top: 20px;
            }
            .form-buttons button {
                padding: 12px 25px;
                font-size: 16px;
                font-weight: 600;
                border: none;
                border-radius: 25px;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            }
            .submit-btn {
                color: #fff;
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
            }
            .submit-btn:hover {
                background: linear-gradient(45deg, #1e3c72, #03e9f4);
                transform: translateY(-3px);
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
            }
            /* Responsive Design */
            @media (max-width: 768px) {
                .password-container {
                    width: 95%;
                    padding: 20px;
                }
                .form-group label {
                    font-size: 14px;
                }
                .form-group input {
                    font-size: 14px;
                    padding: 10px 35px 10px 10px;
                }
                .toggle-password {
                    font-size: 12px;
                }
                .form-buttons button {
                    font-size: 14px;
                    padding: 10px 20px;
                }
            }
        </style>
        <%
            String selectQry = "select * from tbl_user where user_id = '" + session.getAttribute("uid") + "'";
            ResultSet rs = con.selectCommand(selectQry);
            rs.next();
            String dbPassword = rs.getString("user_password");

            if (request.getParameter("btnChange") != null) {
                String currentPassword = request.getParameter("txtCurrent");
                String newPassword = request.getParameter("txtNew");
                String confirmPassword = request.getParameter("txtConfirm");

                if (dbPassword.equals(currentPassword)) {
                    if (newPassword.equals(confirmPassword)) {
                        String upQry = "update tbl_user set user_password = '" + newPassword + "' where user_id = '" + session.getAttribute("uid") + "'";
                        if (con.executeCommand(upQry)) {
        %>
        <script>
            alert("Password Changed Successfully");
            window.location = "ChangePassword.jsp";
        </script>
        <%
                        }
                    } else {
        %>
        <script>
            alert("New Password and Confirm Password Do Not Match");
            window.location = "ChangePassword.jsp";
        </script>
        <%
                    }
                } else {
        %>
        <script>
            alert("Current Password is Incorrect");
            window.location = "ChangePassword.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <div class="password-container" style="margin-top: 150px;">
            <h1>Change Password</h1>
            <form class="password-form" method="post">
                <div class="form-group">
                    <label for="txtCurrent">Current Password</label>
                    <input type="text" id="txtCurrent" name="txtCurrent" value="<%=rs.getString("user_password")%>" readonly>
                </div>
                <div class="form-group">
                    <label for="txtNew">New Password</label>
                    <input type="password" id="txtNew" name="txtNew" placeholder="Enter new password" required>
                    <span class="toggle-password" onclick="togglePassword('txtNew')"></span>
                </div>
                <div class="form-group">
                    <label for="txtConfirm">Confirm Password</label>
                    <input type="password" id="txtConfirm" name="txtConfirm" placeholder="Confirm new password" required>
                    <span class="toggle-password" onclick="togglePassword('txtConfirm')"></span>
                </div>
                <div class="form-buttons">
                    <button type="submit" name="btnChange" class="submit-btn">Change Password</button>
                </div>
            </form>
        </div>

        <script>
            function togglePassword(inputId) {
                const input = document.getElementById(inputId);
                const toggle = input.nextElementSibling;
                if (input.type === "password") {
                    input.type = "text";
                    toggle.textContent = "Hide";
                } else {
                    input.type = "password";
                    toggle.textContent = "Show";
                }
            }
        </script>
    </body>
</html>

<%@ include file="Foot.jsp" %>