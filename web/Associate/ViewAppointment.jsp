<%-- 
    Document   : ViewAppointment
    Created on : 28 Feb, 2025, 2:33:38 PM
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
        <title>View Appointment</title>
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
                width: 70%; /* Adjusted width for fewer columns */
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
    </head>
    <body>
        <br/><br/><br/><br/><br/>
        <h1>View Appointments</h1>
        <form method="post">
            <table border="0">
                <tr>
                    <th>Appointment Number</th>
                    <th>Appointment Details</th>
                    <th>Action</th>
                </tr>
                <%
                    String selectAppointment = "select * from tbl_appointment";
                    ResultSet rs = con.selectCommand(selectAppointment);
                    while (rs.next()) {
                %>
                <tr>  
                    <td><%=rs.getString("appointment_number")%></td>
                    <td><%=rs.getString("appointment_details")%></td>
                    <td>
                        <a href="Request.jsp?AppointmentId=<%=rs.getString("appointment_id")%>" class="a">Request</a>
                    </td>
                </tr>
                <% } %>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>