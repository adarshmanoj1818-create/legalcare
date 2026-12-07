<%-- 
    Document   : InformationProcurementConsortiumRegistration
    Created on : Jan 26, 2025, 8:37:05 PM
    Author     : psst
--%>
<jsp:include page="Head.jsp" />
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Legal Pool Registration</title>
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
            }
            .container {
                width: 600px;
                margin: 50px auto;
                text-align: center;
            }
            h1 {
                color: #2c3e50; /* Darker color for better contrast */
                margin-bottom: 0;
                background: #ffffff;
                padding: 20px;
                border-radius: 6px 6px 0 0;
                box-shadow: 0px 4px 20px rgba(0, 0, 0, 0.2);
                font-size: 24px;
                font-weight: 600;
            }
            table {
                width: 100%;
                background: #ffffff;
                border-radius: 0 0 6px 6px;
                box-shadow: 0px 4px 20px rgba(0, 0, 0, 0.2);
            }
            td {
                padding: 15px; /* Increased padding for better spacing */
                color: #2c3e50; /* Darker text color */
                font-weight: 500;
            }
            input[type="text"], input[type="email"], input[type="password"] {
                width: 100%;
                padding: 12px; /* Increased padding */
                border: 2px solid #dfe6e9;
                border-radius: 6px;
                font-size: 16px;
                transition: 0.3s;
                box-sizing: border-box;
                color: #2c3e50;
                background: #f8f9fa; /* Light background for inputs */
            }
            input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus {
                border-color: #764ba2;
                outline: none;
                background: #ffffff;
            }
            input[type="submit"] {
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #ffffff;
                padding: 12px 20px;
                border: none;
                border-radius: 6px;
                cursor: pointer;
                font-size: 18px;
                transition: 0.3s;
                width: 50%;
                font-weight: 600;
                text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.2); /* Added for better visibility */
            }
            input[type="submit"]:hover {
                background: linear-gradient(135deg, #764ba2, #667eea);
            }
            .error {
                color: #e74c3c; /* Brighter red for better visibility */
                font-size: 12px;
                display: none;
                text-align: left;
                margin-top: 5px;
                font-weight: 500;
            }
            td {
                position: relative;
            }
            .form-container {
                background: #ffffff;
                border-radius: 6px;
            }
        </style>
        <%
            if (request.getParameter("btnSubmit") != null) {
                String name = request.getParameter("txtName");
                String email = request.getParameter("txtEmail");
                String password = request.getParameter("txtPwd");
              
                String selectQry = "insert into tbl_legalpool(legalpool_name, legalpool_email, legalpool_password) "
                        + "values('" + name + "', '" + email + "', '" + password + "')";

                if (con.executeCommand(selectQry)) {
                    out.println("<script>alert('Inserted')</script>");
                } 
            } 
        %>
    </head>
    <body>
        <br/> <br/> <br/> <br/>
        <div class="container">
            <h1>Legal Pool Registration</h1>
            <div class="form-container">
                <form action="" method="post" onsubmit="return validateForm()">
                    <table>
                        <tr>
                            <td>Officer Name</td>
                            <td>
                                <input type="text" name="txtName" id="txtName" required />
                                <span class="error" id="nameError">Name should be 3-50 characters long and contain only letters</span>
                            </td>
                        </tr>
                        <tr>
                            <td>Officer Email</td>
                            <td>
                                <input type="email" name="txtEmail" id="txtEmail" required />
                                <span class="error" id="emailError">Enter a valid email address</span>
                            </td>
                        </tr>
                        <tr>
                            <td>Officer Password</td>
                            <td>
                                <input type="password" name="txtPwd" id="txtPwd" required />
                                <span class="error" id="passwordError">Password must be 8-20 characters with letters, numbers, and special characters</span>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" align="center">
                                <input type="submit" name="btnSubmit" value="Submit" />
                            </td>
                        </tr>
                    </table>
                </form>
            </div>  
        </div>

        <script>
            function validateForm() {
                let isValid = true;
                document.querySelectorAll('.error').forEach(error => error.style.display = 'none');

                const name = document.getElementById('txtName').value;
                if (!/^[a-zA-Z\s]{3,50}$/.test(name)) {
                    document.getElementById('nameError').style.display = 'block';
                    isValid = false;
                }

                const email = document.getElementById('txtEmail').value;
                if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                    document.getElementById('emailError').style.display = 'block';
                    isValid = false;
                }

                const password = document.getElementById('txtPwd').value;
                if (!/^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,20}$/.test(password)) {
                    document.getElementById('passwordError').style.display = 'block';
                    isValid = false;
                }

                return isValid;
            }
        </script>
    </body>
</html>