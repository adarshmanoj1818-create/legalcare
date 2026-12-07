<%-- 
    Document   : AcceptedEnquiry
    Created on : 13 Mar, 2025, 12:50:06 PM
    Author     : ASUS
--%>
<jsp:include page="Head.jsp" />
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<%@page import="java.sql.ResultSet"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Hotel List</title>
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #fff;
                text-align: center;
                margin: 0;
                padding: 0;
            }
            .container {
                background: rgba(255, 255, 255, 0.2);
                box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.2);
                border-radius: 10px;
                backdrop-filter: blur(10px);  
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
            if (request.getParameter("rejectId") != null) {
                String deleteQry = "update tbl_chef set chef_status = 2 where chef_id  = '" + request.getParameter("rejectId") + "'";
                if (con.executeCommand(deleteQry)) {
        %>
        <script>
            alert("Rejected");
            window.location = "RejectChef.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <p style="margin-top: 100px"></p>
        <div class="container">
            <div class="table-container">
                <table cellpadding="5">
                    <thead>
                        <tr>
                            <th>SL.NO</th>
                            <th>Enquiry Case Number</th>
                            <th>Name</th>
                            <th>Enquiry Details</th>
                            <th>District</th>
                            <th>Place</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%  int i = 0;
                            String selQry = "SELECT * FROM tbl_enquiry e INNER JOIN tbl_place p ON e.place_id = p.place_id INNER JOIN tbl_district d ON d.district_id = p.district_id where e.enquiry_case_status = 1";
                            ResultSet rs = con.selectCommand(selQry);
                            while (rs.next()) {
                                i++;
                        %>
                        <tr>
                            <td><%=i%></td>
                            <td><%=rs.getString("enquiry_case_number")%></td>
                            <td><%=rs.getString("name")%></td>
                            <td><%=rs.getString("enquiry_details")%></td>
                            <td><%=rs.getString("district_name")%></td>
                            <td><%=rs.getString("place_name")%></td>
                            <td class="btn-container">
                                <%
                                    String replyStatus = rs.getString("enquiry_case_status");
                                    int status = Integer.parseInt(replyStatus);
                                    String reply = rs.getString("enquiry_reply");
                                    if (status == 1) {
                                %>
                                <a href="Reply.jsp?replyId=<%=rs.getString("enquiry_id")%>">Reply</a>
                                <%
                                } else {
                                %>
                                <span><%=reply%></span>
                                <%
                                    }
                                %>
                            </td>
                        </tr>
                        <%
                            }
                        %>
                    </tbody>
                </table>
            </div>
        </div>
    </body>
</html>
<jsp:include page="Foot.jsp" />