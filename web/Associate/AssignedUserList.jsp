<%-- 
    Document   : AssignList
    Created on : 27 Feb, 2025, 4:47:00 PM
    Author     : ASUS
--%>
<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Assigned User</title>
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
                width: 90%; /* Wider table for more columns */
                margin: 0 auto;
                border-collapse: collapse;
                background-color: #f5f6f5;
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
                border-radius: 12px;
                overflow: hidden;
            }
            td, th {
                padding: 15px;
                font-size: 1.1em;
                color: #2c3e50;
                text-align: center;
            }
            th {
                background-color: #2c3e50;
                color: #d4af37;
                font-weight: bold;
                text-transform: uppercase;
            }
            tr:nth-child(even) {
                background-color: #e8ecef;
            }
            tr:nth-child(odd) {
                background-color: #f5f6f5;
            }
            img {
                border-radius: 50%;
                border: 3px solid #d4af37;
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }
            img:hover {
                transform: scale(1.1);
                box-shadow: 0 0 10px rgba(212, 175, 55, 0.7);
            }
            .a {
                text-decoration: none;
                color: #fff;
                background-color: #2c3e50;
                padding: 8px 15px;
                border-radius: 5px;
                font-size: 1em;
                transition: background-color 0.3s ease, transform 0.2s ease;
            }
            .a:hover {
                background-color: #d4af37;
                transform: translateY(-2px);
            }
        </style>
        <%
            if (request.getParameter("confirm") != null) {
                String updateQuery = "update tbl_assign_associate set assign_associate_status = 2 where assign_associate_id = '" + request.getParameter("confirm") + "'";
                if (con.executeCommand(updateQuery)) {
        %>
        <script>
            alert("Updated");
            window.location = "ConfirmedUser.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <br/><br/><br/><br/><br/>
        <h1>Assigned Users</h1>
        <form>
            <table border="0">
                <tr>
                    <th>SLNO</th>
                    <th>Photo</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Contact</th>
                    <th>Address</th>
                    <th>Gender</th>
                    <th>District</th>
                    <th>Place</th>
                    <th>Action</th>
                </tr>
                <%
                    int i = 0;
                    String selAssignAssociate = "select * from tbl_assign_associate a inner join tbl_user u on u.user_id = a.user_id inner join tbl_place p on p.place_id = u.place_id inner join tbl_district d on d.district_id = p.place_id where assign_associate_status = 1";
                    ResultSet rsA = con.selectCommand(selAssignAssociate);
                    while (rsA.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><img src="../Assets/Files/User/Photo/<%=rsA.getString("user_photo")%>" width="80" height="80" alt="User Photo"/></td>
                    <td><%=rsA.getString("user_name")%></td>
                    <td><%=rsA.getString("user_email")%></td>
                    <td><%=rsA.getString("user_contact")%></td>
                    <td><%=rsA.getString("user_address")%></td>
                    <td><%=rsA.getString("user_gender")%></td>
                    <td><%=rsA.getString("district_name")%></td>
                    <td><%=rsA.getString("place_name")%></td>
                    <td>
                        <a href="AssignedUserList.jsp?confirm=<%=rsA.getString("assign_associate_id")%>" class="a">Confirm</a>
                    </td>
                </tr>
                <% } %>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>