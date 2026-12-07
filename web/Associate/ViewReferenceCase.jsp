<%-- 
    Document   : ViewReferenceCase
    Created on : 15 Mar, 2025, 2:52:11 PM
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
        <title>Reference CaseSheet List</title>
        <style>
            body {
                font-family: 'Georgia', serif;
                background: linear-gradient(135deg, #2c3e50, #4a627a);
                margin: 0;
                padding: 30px;
            }
            h2 {
                color: #d4af37;
                text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
                font-size: 2.5em;
                text-align: center;
                margin-bottom: 20px;
            }
            table {
                width: 90%; /* Wider table for multiple columns */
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
                border-radius: 10px;
                border: 3px solid #d4af37;
                transition: transform 0.3s ease, box-shadow 0.3s ease;
            }
            img:hover {
                transform: scale(1.1);
                box-shadow: 0 0 10px rgba(212, 175, 55, 0.7);
            }
        </style>
    </head>
    <body>
        <br/><br/><br/><br/><br/>
        <h2>Reference CaseSheet List</h2>
        <form method="post">
            <table border="0">
                <tr>
                    <th>CaseSheet ID</th>
                    <th>Attachment</th>
                    <th>Article Tag</th>
                    <th>Title</th>
                    <th>Content</th>
                    <th>Section</th>
                    <th>Sub-Section</th>
                    <th>Category</th>
                    <th>Sub-Category</th>
                </tr>
                <%
                    // Query to fetch CaseSheet records
                    String fetchCases = "SELECT * FROM tbl_chargesheet ch inner join tbl_subsection su on ch.subsection_id = su.subsection_id inner join tbl_section s on s.section_id = su.section_id inner join tbl_subcategory sc on sc.subcategory_id = s.subcategory_id inner join tbl_category c on c.category_id = sc.category_id where ch.chargesheet_status = 1";
                    ResultSet caseRs = con.selectCommand(fetchCases);

                    while (caseRs.next()) {
                %>
                <tr>
                    <td><%= caseRs.getString("chargesheet_number")%></td>
                    <td><img src="../Assets/Files/Casesheet/Proof/<%= caseRs.getString("chargesheet_attachment")%>" width="80" height="80" alt="Attachment"/></td>
                    <td><%= caseRs.getString("article_tags")%></td>
                    <td><%= caseRs.getString("chargesheet_title")%></td>
                    <td><%= caseRs.getString("chargesheet_content")%></td>
                    <td><%= caseRs.getString("section_name")%></td>
                    <td><%= caseRs.getString("subsection_name")%></td>
                    <td><%= caseRs.getString("category_name")%></td>
                    <td><%= caseRs.getString("subcategory_name")%></td>
                </tr>
                <% } %>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>