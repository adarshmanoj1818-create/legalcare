<%-- 
    Document   : Userlist
    Created on : 14 Dec, 2024, 11:26:58 AM
    Author     : ACER
--%>
<%@ include file="Head.jsp" %>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>User List</title>
        <style>
            .h1 {
                color: #333;
                margin-bottom: 20px;
            }
            table {
                width: 90%;
                max-width: 1200px;
                border-collapse: collapse;
                background: #fff;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.1);
                border-radius: 10px;
                overflow: hidden;
            }
            th, td {
                padding: 15px;
                text-align: center;
            }
            th {
                background: linear-gradient(135deg, #007bff, #0056b3);
                color: white;
                font-weight: bold;
            }
            tr:nth-child(even) {
                background-color: #f9f9f9;
            }
            tr:hover {
                background-color: #f1f1f1;
                transition: 0.3s ease-in-out;
            }
            .img {
                border-radius: 50%;
                width: 80px;
                height: 80px;
                object-fit: cover;
                border: 3px solid #007bff;
                transition: transform 0.3s;
            }
            .img:hover {
                transform: scale(1.1);
            }
        </style>
    </head>
    <body>
        <p style="margin-top: 100px"></p>
        <table align="center" cellpadding="5">

            <tr>
                <th>SlNo</th>
                <th>Photo </th>
                <th>Name</th>
                <th>Address</th>
                <th>Contact</th>
                <th>Email</th>
                <th>District</th>
                <th>Place</th>
                <th>Gender</th>
            </tr>
            <%
                int i = 0;
                String selQry = " select * from tbl_user u inner join tbl_place p on u.place_id = p.place_id inner join tbl_district d on d.district_id  = p.district_id";
                ResultSet rs = con.selectCommand(selQry);
                while (rs.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                <td><img src="../Assets/Files/User/Photo/<%=rs.getString("user_photo")%>" width="100" height="100" class="img" /></td>
                <td><%=rs.getString("user_name")%></td>
                <td><%=rs.getString("user_address")%></td>
                <td><%=rs.getString("user_contact")%></td>
                <td><%=rs.getString("user_email")%></td>
                <td><%=rs.getString("district_name")%></td>
                <td><%=rs.getString("place_name")%></td>
                <td><%=rs.getString("user_gender")%></td>
            </tr>
            <%
                }
            %>
        </table>
    </body>
</html>
<%@ include file="Foot.jsp" %>
