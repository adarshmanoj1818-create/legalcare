<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>My Legal Profile</title>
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
            
            .profile-card {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.2);
                padding: 40px;
                max-width: 650px;
                margin: 0 auto;
                position: relative;
                overflow: hidden;
            }
            
            .profile-card::before {
                content: '';
                position: absolute;
                top: -50px;
                left: -50px;
                width: 100px;
                height: 100px;
                background: radial-gradient(circle, #ff8787 0%, transparent 70%);
                opacity: 0.3;
            }
            
            .profile-card::after {
                content: '';
                position: absolute;
                bottom: -50px;
                right: -50px;
                width: 100px;
                height: 100px;
                background: radial-gradient(circle, #87cefa 0%, transparent 70%);
                opacity: 0.3;
            }
            
            .profile-header {
                color: #ff4444;
                text-align: center;
                margin-bottom: 40px;
                font-weight: 800;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            }
            
            .table-profile {
                width: 100%;
                margin-bottom: 30px;
                border: none;
            }
            
            .table-profile td {
                padding: 20px;
                border-radius: 10px;
                margin: 5px 0;
            }
            
            .label-cell {
                background: linear-gradient(90deg, #ff8787, #ff6b6b);
                color: white;
                font-weight: 600;
                width: 40%;
            }
            
            .value-cell {
                background: #ffffff;
                color: #333;
                box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
            }
            
            .btn-custom {
                padding: 12px 30px;
                margin: 0 15px;
                border-radius: 30px;
                text-decoration: none;
                transition: all 0.3s ease;
                font-weight: 600;
                box-shadow: 0 5px 15px rgba(0,0,0,0.2);
            }
            
            .btn-edit {
                background: linear-gradient(45deg, #ff8787, #ff4444);
                color: white;
            }
            
            .btn-edit:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(255,68,68,0.4);
                color: white;
            }
            
            .btn-password {
                background: linear-gradient(45deg, #4ecdc4, #45b7d1);
                color: white;
            }
            
            .btn-password:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(69,183,209,0.4);
                color: white;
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
        %>
    </head>
    <body>
        <div class="container mt-5">
            <div class="profile-card">
                <h1 class="profile-header">My Legal Profile</h1>
                <form action='' method='post'>
                    <table class="table-profile">
                        <tr>
                            <td class="label-cell"><i class="fas fa-user icon"></i>Name</td>
                            <td class="value-cell"><%=rs.getString("legalpool_name")%></td>
                        </tr>
                        <tr>
                            <td class="label-cell"><i class="fas fa-envelope icon"></i>Email</td>
                            <td class="value-cell"><%=rs.getString("legalpool_email")%></td>
                        </tr>
                    </table>
                    <div class="text-center">
                        <a href="EditProfile.jsp" class="btn-custom btn-edit">
                            <i class="fas fa-edit icon"></i>Edit Profile
                        </a>
                        <a href="ChangePassword.jsp" class="btn-custom btn-password">
                            <i class="fas fa-lock icon"></i>Change Password
                        </a>
                    </div>
                </form>
            </div>
        </div>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>
<%@ include file="Foot.jsp" %>