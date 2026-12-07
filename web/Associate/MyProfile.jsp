<%-- 
    Document   : MyProfile
    Created on : Jan 21, 2025, 10:55:09 PM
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
        <title>My Profile</title>
        <style>
            body {
                font-family: 'Georgia', serif; /* Sophisticated font */
                background: linear-gradient(135deg, #2c3e50, #4a627a); /* Deep navy gradient */
                margin: 0;
                padding: 30px;
            }
            h1 {
                color: #d4af37; /* Soft gold */
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
                font-size: 2.8em;
                text-align: center;
                margin-bottom: 20px;
            }
            table {
                width: 50%;
                margin: 0 auto;
                border-collapse: collapse;
                background-color: #f5f6f5; /* Off-white */
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
                border-radius: 12px;
                overflow: hidden;
            }
            td {
                padding: 18px;
                font-size: 1.2em;
                color: #2c3e50; /* Navy text */
            }
            tr:nth-child(even) {
                background-color: #e8ecef; /* Light gray */
            }
            tr:nth-child(odd) {
                background-color: #f5f6f5; /* Off-white */
            }
           
            img {
                border-radius: 50%;
                border: 5px solid #d4af37; /* Gold border */
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }
            img:hover {
                transform: scale(1.1);
                box-shadow: 0 0 15px rgba(212, 175, 55, 0.7); /* Gold glow */
            }
            .a {
                text-decoration: none;
                color: #fff;
                background-color: #2c3e50; /* Navy buttons */
                padding: 12px 25px;
                margin: 0 15px;
                border-radius: 8px;
                font-size: 1.1em;
                transition: background-color 0.3s ease, transform 0.2s ease;
            }
            .a:hover {
                background-color: #d4af37; /* Gold on hover */
                transform: translateY(-2px); /* Slight lift effect */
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
        %>
    </head>
    <body>
        <br/><br/><br/>
        <form action="" method="post">
            <h1>My Profile</h1>
            <table border="0">
                <tr>
                    <td colspan="2" align="center">
                        <img src="../Assets/Files/Associate/Photo/<%=rs.getString("associate_photo")%>" width="130" height="130" alt="Profile Photo"/>
                    </td>
                </tr>    
                <tr>
                    <td><b>Name</b></td>
                    <td><%=rs.getString("associate_name")%></td>
                </tr>
                <tr>
                    <td><b>Email</b></td>
                    <td><%=rs.getString("associate_email")%></td>
                </tr>
                <tr>
                    <td><b>Address</b></td>
                    <td><%=rs.getString("associate_address")%></td>
                </tr>
                <tr>
                    <td colspan="2" class="button-row">
                        <a href="EditProfile.jsp" class="a">Edit Profile</a>
                        <a href="ChangePassword.jsp" class="a">Change Password</a>
                    </td>
                </tr>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>