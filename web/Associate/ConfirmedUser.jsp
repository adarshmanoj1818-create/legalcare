<%-- 
    Document   : ConfirmedUser
    Created on : 27 Feb, 2025, 5:55:09 PM
    Author     : ASUS
--%>

<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Confirmed User</title>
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
                width: 80%;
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
            a {
                text-decoration: none;
                color: #fff;
                background-color: #2c3e50; /* Navy buttons */
                padding: 12px 25px;
                margin: 5px 0; /* Added margin between links */
                border-radius: 8px;
                font-size: 1.1em;
                display: block; /* Makes the links stack vertically */
                transition: background-color 0.3s ease, transform 0.2s ease;
            }
            a:hover {
                background-color: #d4af37; /* Gold on hover */
                transform: translateY(-2px); /* Slight lift effect */
            }
        </style>
        <%
            if (request.getParameter("confirm") != null) {
                String updateQuery = "update tbl_assign_associate set assign_associate_status = 3  where assign_associate_id  = '" + request.getParameter("confirm") + "'";
                if (con.executeCommand(updateQuery)) {
        %>
        <script>
            alert("Updated");
            window.location = "AssignedUserList.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <h1 align="center">Confirmed User</h1>
        <form>
            <table border="1" align="center">
                <tr>
                    <td>SLNO</td>
                    <td>Photo</td>
                    <td>Name</td>
                    <td>Email</td>
                    <td>Contact</td>
                    <td>Address</td>
                    <td>Gender</td>
                    <td>District</td>
                    <td>Place</td>
                    <td>Action</td>
                </tr>
                <%
                    int i = 0;
                    String selAssignAssociate = "select * from tbl_assign_associate a inner join tbl_user u on u.user_id  = a.user_id inner join tbl_place p on p.place_id = u.place_id inner join tbl_district d on d.district_id = p.place_id where assign_associate_status = 2";
                    ResultSet rsA = con.selectCommand(selAssignAssociate);
                    while (rsA.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><img src="../Assets/Files/User/Photo/<%=rsA.getString("user_photo")%>"  width="100" height="100"/></td>
                    <td><%=rsA.getString("user_name")%></td>
                    <td><%=rsA.getString("user_email")%></td>
                    <td><%=rsA.getString("user_contact")%></td>
                    <td><%=rsA.getString("user_address")%></td>
                    <td><%=rsA.getString("user_gender")%></td>
                    <td><%=rsA.getString("district_name")%></td>
                    <td><%=rsA.getString("place_name")%></td>
                    <td>
                        <a href="AssignedUserList.jsp?confirm=<%=rsA.getString("assign_associate_id")%>">Confirm</a>
                        <a href="ViewAppointment.jsp">View Appointment</a>
                    </td>
                </tr>
                <% }%>
            </table>
        </form>
    </body>
</html>
