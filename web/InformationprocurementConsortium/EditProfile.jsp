<%-- 
    Document   : EditProfile
    Created on : Jan 26, 2025, 11:00:27 PM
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
        <title>Edit Legal Profile</title>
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
            
            .edit-card {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.2);
                padding: 40px;
                max-width: 650px;
                margin: 0 auto;
                position: relative;
                overflow: hidden;
            }
            
            .edit-card::before {
                content: '';
                position: absolute;
                top: -50px;
                left: -50px;
                width: 100px;
                height: 100px;
                background: radial-gradient(circle, #ff8787 0%, transparent 70%);
                opacity: 0.3;
            }
            
            .edit-card::after {
                content: '';
                position: absolute;
                bottom: -50px;
                right: -50px;
                width: 100px;
                height: 100px;
                background: radial-gradient(circle, #87cefa 0%, transparent 70%);
                opacity: 0.3;
            }
            
            .edit-header {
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
            }
            
            .btn-submit {
                background: linear-gradient(45deg, #ff8787, #ff4444);
                color: white;
                padding: 12px 30px;
                border: none;
                border-radius: 30px;
                font-weight: 600;
                box-shadow: 0 5px 15px rgba(0,0,0,0.2);
                transition: all 0.3s ease;
                width: 200px;
            }
            
            .btn-submit:hover {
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
            
            if (request.getParameter("btnEdit") != null) {
                String name = request.getParameter("txtName");
                String email = request.getParameter("txtEmail");
                
                String upQry = "update tbl_legalpool set legalpool_name= '" + name + "', legalpool_email = '" + email + "' where legalpool_id = '" + session.getAttribute("lid") + "'";

                if (con.executeCommand(upQry)) {
                    %>
                    <script>
                        alert("Updated");
                        window.location="EditProfile.jsp";
                    </script>
                    <%
                } 
            }
        %>
    </head>
    <body>
        <div class="container mt-5">
            <div class="edit-card">
                <h1 class="edit-header">Edit Profile</h1>
                <form action='' method='post'>
                    <table class="form-table">
                        <tr>
                            <td class="label-cell"><i class="fas fa-user icon"></i>Name</td>
                            <td class="input-cell">
                                <input type="text" class="form-control" value="<%=rs.getString("legalpool_name")%>" name="txtName" required>
                            </td>
                        </tr>
                        <tr>
                            <td class="label-cell"><i class="fas fa-envelope icon"></i>Email</td>
                            <td class="input-cell">
                                <input type="email" class="form-control" value="<%=rs.getString("legalpool_email")%>" name="txtEmail" required>
                            </td>
                        </tr>
                        <tr>
                            <td colspan='2' class="text-center">
                                <button type='submit' name='btnEdit' class="btn-submit">
                                    <i class="fas fa-save icon"></i>Save Changes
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