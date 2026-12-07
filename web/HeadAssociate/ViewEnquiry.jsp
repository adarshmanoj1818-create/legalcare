<%-- 
    Document   : ViewEnquiry
    Created on : 13 Mar, 2025, 11:51:27 AM
    Author     : ASUS
--%>
<jsp:include page="Head.jsp" />
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <style>
            /* Navbar visibility fix */
            body {
                font-family: Arial, sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #fff;
                text-align: center;
                padding: 20px;
                margin-top: 0; /* Changed from 80px to 0 */
            }

            /* Add styling for navbar container if needed */
            .navbar-container {
                position: relative;
                width: 100%;
                z-index: 1000;
            }

            /* Main content positioning */
            .main-content {
                margin-top: 20px;
                padding-top: 20px;
            }

            /* Enhanced Table Styling */
            table {
                width: 80%;
                margin: 25px auto;
                border-collapse: separate;
                border-spacing: 0;
                background: rgba(255, 255, 255, 0.2);
                color: #333;
                border-radius: 12px;
                overflow: hidden;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
                transition: all 0.3s ease;
            }

            table:hover {
                transform: translateY(-5px);
                box-shadow: 0 12px 25px rgba(0, 0, 0, 0.3);
            }

            th {
                background: linear-gradient(135deg, #2575fc, #6a11cb);
                color: white;
                padding: 15px;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 1px;
                font-size: 14px;
                position: relative;
            }

            td {
                padding: 12px 15px;
                font-size: 15px;
                transition: background 0.3s ease;
            }

            tr:hover td {
                background-color: rgba(37, 117, 252, 0.1);
            }

            /* Form table specific */
            table:first-of-type {
                max-width: 600px;
            }

            /* Listing table specific */
            table:nth-of-type(2) {
                margin-top: 40px;
            }

            /* Improved form elements */
            select {
                width: 100%;
                padding: 12px;
                border: 1px solid #ddd;
                border-radius: 8px;
                font-size: 15px;
                box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
                background: white;
                transition: all 0.3s;
            }

            select:focus {
                border-color: #2575fc;
                box-shadow: 0 0 0 3px rgba(37, 117, 252, 0.25);
                outline: none;
            }

            input[type="submit"] {
                background: linear-gradient(135deg, #2575fc, #6a11cb);
                color: white;
                padding: 12px 25px;
                border: none;
                border-radius: 8px;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
                letter-spacing: 0.5px;
                text-transform: uppercase;
            }

            input[type="submit"]:hover {
                background: linear-gradient(135deg, #1a5bbd, #5a0dab);
                transform: translateY(-2px);
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.25);
            }

            /* Delete link styling */
            .a {
                color: #ff3860;
                text-decoration: none;
                font-weight: 600;
                position: relative;
                padding: 5px 10px;
                border-radius: 5px;
                transition: all 0.3s;
            }

            .a::after {
                content: '';
                position: absolute;
                width: 0;
                height: 2px;
                bottom: 0;
                left: 50%;
                background-color: #ff3860;
                transition: all 0.3s;
                transform: translateX(-50%);
            }

            .a {
                background-color: rgba(255, 56, 96, 0.1);
                text-decoration: none;
            }

            .a:hover::after {
                width: 80%;
            }

            /* Status message styling */
            #statusMessage {
                margin-top: 25px;
                padding: 15px;
                border-radius: 10px;
                background-color: rgba(255, 255, 255, 0.2);
                backdrop-filter: blur(5px);
                font-weight: 600;
                font-size: 18px;
                letter-spacing: 0.5px;
                transition: all 0.5s;
            }
        </style>
        <%
            if (request.getParameter("acceptId") != null) {
                String deleteQry = "update tbl_enquiry set enquiry_case_status = 1 where enquiry_id = '" + request.getParameter("acceptId") + "'";
                if (con.executeCommand(deleteQry)) {
        %>
        <script>
            alert("Accepted");
            window.location = "AcceptedEnquiry.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <br /><br /><br /><br />
    <body>
        <form>
            <table border="1" align="center">
                <tr>
                    <td>SLNO</td>
                    <td>Name</td>
                    <td>Detail</td>
                    <td>Fee</td>
                    <td>District</td>
                    <td>Place</td>
                    <td>Reply</td>
                </tr>
                <%
                    int i = 0;
                    String selectQuery = "select * from tbl_enquiry e inner join tbl_place p on p.place_id  = e.place_id inner join tbl_district d on d.district_id  = p.district_id where e.enquiry_case_status = 0 or e.enquiry_case_status = 2";
                    ResultSet rs = con.selectCommand(selectQuery);
                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("name")%></td>
                    <td><%=rs.getString("enquiry_details")%></td>
                    <td><%=rs.getString("fee")%></td>
                    <td><%=rs.getString("district_name")%></td>
                    <td><%=rs.getString("place_name")%></td>
                    <td>
                        <%
                            String replyStatus = rs.getString("enquiry_case_status");
                            int status = Integer.parseInt(replyStatus);
                            String reply = rs.getString("enquiry_reply");
                            if (status == 0) {
                        %>
                        <a href="ViewEnquiry.jsp?acceptId=<%=rs.getString("enquiry_id")%>" class="btn btn-accept">Accept</a>
                        <%
                        } else {
                        %>
                        <span><%=reply%></span>
                        <%
                            }
                        %>
                    </td>
                </tr>
                <% }%>
            </table>
        </form>
    </body>
</html>

<jsp:include page="Foot.jsp" />
