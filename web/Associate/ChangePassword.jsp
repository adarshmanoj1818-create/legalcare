<%-- 
    Document   : ChangePassword
    Created on : Jan 22, 2025, 9:23:36 PM
    Author     : psst
--%>
<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Change Password</title>
        <style>
            body {
                font-family: 'Georgia', serif;
                background: linear-gradient(135deg, #2c3e50, #4a627a);
                margin: 0;
                padding: 30px;
            }
            h1 {
                color: #d4af37;
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
                font-size: 2.8em;
                text-align: center;
                margin-bottom: 20px;
            }
            table {
                width: 50%;
                margin: 0 auto;
                border-collapse: collapse;
                background-color: #f5f6f5;
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
                border-radius: 12px;
                overflow: hidden;
            }
            td {
                padding: 18px;
                font-size: 1.2em;
                color: #2c3e50;
            }
            tr:nth-child(even) {
                background-color: #e8ecef;
            }
            tr:nth-child(odd) {
                background-color: #f5f6f5;
            }
            input[type="text"],
            input[type="password"] { /* Changed to password type for security */
                width: 100%;
                padding: 10px;
                font-size: 1em;
                border: 2px solid #2c3e50;
                border-radius: 5px;
                box-sizing: border-box;
                transition: border-color 0.3s ease;
            }
            input[type="text"]:focus,
            input[type="password"]:focus {
                border-color: #d4af37;
                outline: none;
            }
            input[type="submit"],
            input[type="reset"] {
                background-color: #2c3e50;
                color: #fff;
                padding: 12px 25px;
                border: none;
                border-radius: 8px;
                font-size: 1.1em;
                cursor: pointer;
                transition: background-color 0.3s ease, transform 0.2s ease;
                margin: 0 10px;
            }
            input[type="submit"]:hover,
            input[type="reset"]:hover {
                background-color: #d4af37;
                transform: translateY(-2px);
            }
            input[type="reset"] {
                background-color: #6c757d; /* Gray for Cancel button */
            }
            input[type="reset"]:hover {
                background-color: #d4af37; /* Gold on hover */
            }
            .button-row {
                text-align: center;
                padding: 25px;
            }
        </style>
        <%
            String selectQry = "select * from tbl_associate where associate_id = '" + session.getAttribute("asid") + "'";
            ResultSet rs = con.selectCommand(selectQry);
            rs.next();
            String dbPassword = rs.getString("associate_password");

            if (request.getParameter("btnChange") != null) {
                String currentPassword = request.getParameter("txtCurrent");
                String newPassword = request.getParameter("txtNew");
                String confirmPassword = request.getParameter("txtConfirm");

                if (dbPassword.equals(currentPassword)) {
                    if (newPassword.equals(confirmPassword)) {
                        String upQry = "update tbl_associate set associate_password = '" + newPassword + "' where associate_id = '" + session.getAttribute("asid") + "'";

                        if (con.executeCommand(upQry)) {
        %>
        <script>
            alert("Password Changed");
            window.location = "ChangePassword.jsp";
        </script>
        <%
                        }
                    } else {
        %>
        <script>
            alert("New Password and Confirm Password do not match");
            window.location = "ChangePassword.jsp";
        </script>
        <%
                    }
                } else {
        %>
        <script>
            alert("Current Password is incorrect");
            window.location = "ChangePassword.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <br/><br/><br/><br/>
        <form action="" method="post">
            <h1>Change Password</h1>
            <table border="0">
                <tr>
                    <td><b>Current Password</b></td>
                    <td>
                        <input type="text" name="txtCurrent" placeholder="Enter current password" value="<%=rs.getString("associate_password")%>"/>
                    </td>
                </tr>
                <tr>
                    <td><b>New Password</b></td>
                    <td>
                        <input type="password" name="txtNew" placeholder="Enter new password" required/>
                    </td>
                </tr>
                <tr>
                    <td><b>Confirm Password</b></td>
                    <td>
                        <input type="password" name="txtConfirm" placeholder="Confirm new password" required/>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" class="button-row">
                        <input type="submit" name="btnChange" value="Save Changes" />
                        <input type="reset" name="btnCancel" value="Cancel" />
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>