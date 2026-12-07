<%-- 
    Document   : AsscociateList
    Created on : 16 Mar, 2025, 6:31:25 PM
    Author     : ASUS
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
                <th>Email</th>
                <th>District</th>
                <th>Place</th>
            </tr>
            <%
                int i = 0;
                String selQry = " select * from tbl_associate a inner join tbl_place p on a.place_id = p.place_id inner join tbl_district d on d.district_id  = p.district_id";
                ResultSet rs = con.selectCommand(selQry);
                while (rs.next()) {
                    i++;
            %>
            <tr>
                <td><%=i%></td>
                <td><img src="../Assets/Files/Associate/Photo/<%=rs.getString("associate_photo")%>" width="100" height="100" class="img" /></td>
                <td><%=rs.getString("associate_name")%></td>
                <td><%=rs.getString("associate_address")%></td>
                <td><%=rs.getString("associate_email")%></td>
                <td><%=rs.getString("district_name")%></td>
                <td><%=rs.getString("place_name")%></td>
            </tr>
            <%
                }
            %>
        </table>
    </body>
</html>
<%@ include file="Foot.jsp" %>
