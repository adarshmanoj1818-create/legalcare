<%-- 
    Document   : ViewEnquiry
    Created on : 13 Mar, 2025, 11:51:27 AM
    Author     : ASUS
--%>
<%@ include file="Head.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Enquiry</title>
        <style>
            body {
                background: linear-gradient(135deg, #1e3c72, #2a5298);
                font-family: 'Poppins', sans-serif;
            }
            .container {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
                animation: fadeIn 0.8s ease-in-out;
            }
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            h1 {
                color: #fff;
                font-size: 32px;
                font-weight: 600;
                text-align: center;
                margin-bottom: 30px;
                letter-spacing: 2px;
                text-transform: uppercase;
                background: linear-gradient(90deg, #03e9f4, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                color: #fff;
            }
            th, td {
                text-align: center;
                background: rgba(255, 255, 255, 0.05);
                border: none;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }
            th {
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                font-weight: 600;
                text-transform: uppercase;
            }
            tr {
                transition: background 0.3s ease;
            }
            tr:hover {
                background: rgba(255, 255, 255, 0.1);
            }
            @media (max-width: 768px) {
                .container {
                    width: 95%;
                    padding: 20px;
                }
                th, td {
                    padding: 10px;
                    font-size: 14px;
                }
            }
        </style>
    </head>
    <body>
        <div class="container" style="margin-top: 150px;">
            <form>
                <table>
                    <tr>
                        <th>SLNO</th>
                        <th>Name</th>
                        <th>Detail</th>
                        <th>Fee</th>
                        <th>District</th>
                        <th>Place</th>
                        <th>Action</th>
                    </tr>
                    <%
                        int i = 0;
                        String selectQuery = "select * from tbl_enquiry e inner join tbl_place p on p.place_id = e.place_id inner join tbl_district d on d.district_id = p.district_id where e.user_id = '"+ session.getAttribute("uid") +"'";
                        ResultSet rs = con.selectCommand(selectQuery);
                        while(rs.next())
                        {
                            i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><%=rs.getString("name")%></td>
                        <td><%=rs.getString("enquiry_details")%></td>
                        <td><%=rs.getString("fee")%></td>
                        <td><%=rs.getString("district_name")%></td>
                        <td><%=rs.getString("place_name")%></td>
                        <td><%=rs.getString("enquiry_reply")%></td>
                    </tr>
                    <% } %>
                </table>
            </form>
        </div>
    </body>
</html>

<%@ include file="Foot.jsp" %>