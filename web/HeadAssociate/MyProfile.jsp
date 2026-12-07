<%-- 
    Document   : MyProfile
    Created on : Jan 21, 2025, 9:28:16 PM
    Author     : psst
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<jsp:include page="Head.jsp" />
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>My Profile</title>
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #fff;
                text-align: center;
                margin: 0;
                padding: 0;
            }
            .profile-container {
                width: 50%;
                margin: 50px auto;
                background: rgba(255, 255, 255, 0.2);
                padding: 20px;
                box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.2);
                border-radius: 10px;
                backdrop-filter: blur(10px);
                margin-top: 100px;  
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            td {
                padding: 12px;
                border-bottom: 1px solid rgba(255, 255, 255, 0.3);
            }
            img {
                border-radius: 50%;
                border: 4px solid #fff;
            }
            .btn-container a {
                display: inline-block;
                margin: 10px;
                padding: 12px 18px;
                text-decoration: none;
                background: #ff7eb3;
                color: white;
                border-radius: 25px;
                font-weight: bold;
                transition: 0.3s;
            }
            .btn-container a:hover {
                background: #ff5277;
                transform: scale(1.1);
            }
            h1 {
                margin-bottom: 20px;
            }
        </style>
        <%
            String selectQry = "select * from tbl_head_associate where head_associate_id = '" + session.getAttribute("hid") + "'";
            ResultSet rs = con.selectCommand(selectQry);
            rs.next();
        %>
    </head>
    <body>
        <div class="profile-container">
            <table>
                <tr>
                    <td colspan="2" align="center">
                        <img src="../Assets/Files/HeadAssociate/Photo/<%=rs.getString("head_associate_photo")%>" width="120" height="120" />
                    </td>
                </tr>
                <tr>
                    <td><b>Name</b></td>
                    <td><%=rs.getString("head_associate_name")%></td>
                </tr>
                <tr>
                    <td><b>Email</b></td>
                    <td><%=rs.getString("head_associate_email")%></td>
                </tr>
                <tr>
                    <td><b>Address</b></td>
                    <td><%=rs.getString("head_associate_address")%></td>
                </tr>
                <tr>
                    <td colspan="2" class="btn-container">
                        <a href="EditProfile.jsp">Edit</a>
                        <a href="ChangePassword.jsp">Change Password</a>
                    </td>
                </tr>
            </table>
        </div>
    </body>
</html>

<jsp:include page="Foot.jsp" />