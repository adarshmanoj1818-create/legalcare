<%-- 
    Document   : ChangePassword
    Created on : Jan 26, 2025, 11:06:53 PM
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
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            body {
                background: linear-gradient(45deg, #ff6b6b, #4ecdc4, #45b7d1);
                background-size: 200% 200%;
                animation: gradientBG 15s ease infinite;
            }
            
            @keyframes gradientBG {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
            }
            
            .password-card {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.2);
                padding: 40px;
                max-width: 650px;
                margin: 0 auto;
                position: relative;
                overflow: hidden;
            }
            
            .password-card::before {
                content: '';
                position: absolute;
                top: -50px;
                left: -50px;
                width: 100px;
                height: 100px;
                background: radial-gradient(circle, #ff8787 0%, transparent 70%);
                opacity: 0.3;
            }
            
            .password-card::after {
                content: '';
                position: absolute;
                bottom: -50px;
                right: -50px;
                width: 100px;
                height: 100px;
                background: radial-gradient(circle, #87cefa 0%, transparent 70%);
                opacity: 0.3;
            }
            
            .password-header {
                color: #ff4444;
                text-align: center;
                margin-bottom: 40px;
                font-weight: 800;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            }
            
            .form-table {
                width: 100%;
                margin-bottom: 30px;
            }
            
            .form-table td {
                padding: 15px;
            }
            
            .label-cell {
                background: linear-gradient(90deg, #ff8787, #ff6b6b);
                color: white;
                font-weight: 600;
                width: 40%;
                border-radius: 10px 0 0 10px;
            }
            
            .input-cell {
                background: #ffffff;
                border-radius: 0 10px 10px 0;
            }
            
            .form-control {
                border: none;
                box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
                padding: 10px;
                width: 100%;
                border-radius: 5px;
                font-size: 14px;
            }
            
            .btn-change {
                background: linear-gradient(45deg, #4ecdc4, #45b7d1);
                color: white;
                padding: 12px 30px;
                border: none;
                border-radius: 30px;
                font-weight: 600;
                box-shadow: 0 5px 15px rgba(0,0,0,0.2);
                transition: all 0.3s ease;
                margin-right: 15px;
            }
            
            .btn-change:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(69,183,209,0.4);
            }
            
            .btn-cancel {
                background: linear-gradient(45deg, #ff8787, #ff4444);
                color: white;
                padding: 12px 30px;
                border: none;
                border-radius: 30px;
                font-weight: 600;
                box-shadow: 0 5px 15px rgba(0,0,0,0.2);
                transition: all 0.3s ease;
            }
            
            .btn-cancel:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(255,68,68,0.4);
            }
            
            .icon {
                margin-right: 10px;
                color: #ffffff;
            }
        </style>
        <%
            String selectQry = "select * from tbl_legalpool where legalpool_id = '" + session.getAttribute("lid") + "'";
            ResultSet rs = con.selectCommand(selectQry);
            rs.next();
            String dbPassword = rs.getString("legalpool_password");

            if (request.getParameter("btnChange") != null) {
                String currentPassword = request.getParameter("txtCurrent");
                String newPassword = request.getParameter("txtNew");
                String confirmPassword = request.getParameter("txtConfirm");

                if (dbPassword.equals(currentPassword)) {
                    if (newPassword.equals(confirmPassword)) {
                        String upQry = "update tbl_legalpool set legalpool_password = '" + newPassword + "' where legalpool_id = '" + session.getAttribute("lid") + "'";
                        if (con.executeCommand(upQry)) {
        %>
        <script>
            alert("Password Changed");
            window.location = "ChangePassword.jsp"
        </script>
        <%
                        }
                    } else {
        %>
        <script>
            alert("Password Not Correct");
            window.location = "ChangePassword.jsp"
        </script>
        <%
                    }
                } else {
        %>
        <script>
            alert("Incorrect Password");
            window.location = "ChangePassword.jsp"
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <div class="container mt-5">
            <div class="password-card">
                <h1 class="password-header">Change Password</h1>
                <form action='' method="post">
                    <table class="form-table">
                        <tr>
                            <td class="label-cell"><i class="fas fa-lock icon"></i>Current Password</td>
                            <td class="input-cell">
                                <input type="text" name="txtCurrent" class="form-control" value="<%=rs.getString("legalpool_password")%>" required>
                            </td>
                        </tr>
                        <tr>
                            <td class="label-cell"><i class="fas fa-key icon"></i>New Password</td>
                            <td class="input-cell">
                                <input type="password" name="txtNew" class="form-control" required>
                            </td>
                        </tr>
                        <tr>
                            <td class="label-cell"><i class="fas fa-check icon"></i>Confirm Password</td>
                            <td class="input-cell">
                                <input type="password" name="txtConfirm" class="form-control" required>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="2" class="text-center">
                                <button type="submit" name="btnChange" class="btn-change">
                                    <i class="fas fa-save icon"></i>Change
                                </button>
                                <button type="reset" name="btnCancel" class="btn-cancel">
                                    <i class="fas fa-times icon"></i>Cancel
                                </button>
                            </td>
                        </tr>
                    </table>
                </form>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
<%@ include file="Foot.jsp" %>