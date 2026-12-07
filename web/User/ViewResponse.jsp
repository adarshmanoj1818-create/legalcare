<%-- 
    Document   : Response
    Created on : 15 Mar, 2025, 3:02:20 PM
    Author     : ASUS
--%>
<%@ include file="Head.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Reference Case-Sheet List</title>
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
            h2 {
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
                margin-top: 20px;
                color: #fff;
            }
            th, td {
                text-align: center;
                background: rgba(255, 255, 255, 0.05);
                border: none;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }
            th {
                padding: 5px;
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
            img {
                width: 100px;
                height: 100px;
                object-fit: cover;
                border-radius: 10px;
                transition: transform 0.3s ease;
            }
            img:hover {
                transform: scale(1.05);
            }
            .a {
                text-decoration: none;
                color: #fff;
                font-weight: 600;
                padding: 8px 15px;
                border-radius: 25px;
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                transition: all 0.3s ease;
                display: inline-block;
            }
            .a:hover {
                background: linear-gradient(45deg, #1e3c72, #03e9f4);
                transform: translateY(-2px);
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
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
                img {
                    width: 80px;
                    height: 80px;
                }
                a {
                    padding: 6px 12px;
                    font-size: 14px;
                }
            }
        </style>
        <%
            if (request.getParameter("response") != null) {
                String updateChargeSheet = "UPDATE tbl_chargesheet SET chargesheet_status = 2 WHERE chargesheet_id = '" + request.getParameter("response") + "'";
                boolean firstQuery = con.executeCommand(updateChargeSheet);
                if(firstQuery){
        %>
        <script>
            alert("Processed successfully!");
            window.location = "Receipt.jsp?response=<%= request.getParameter("response")%>";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <div class="container" style="margin-top: 150px;">
            <h2>Reference Case-Sheet List</h2>
            <form method="post">
                <table>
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
                        <th>Action</th>
                    </tr>
                    <%
                        String fetchCases = "SELECT * FROM tbl_chargesheet ch inner join tbl_subsection su on ch.subsection_id = su.subsection_id inner join tbl_section s on s.section_id = su.section_id inner join tbl_subcategory sc on sc.subcategory_id = s.subcategory_id inner join tbl_category c on c.category_id = sc.category_id where ch.chargesheet_status = 1";
                        ResultSet caseRs = con.selectCommand(fetchCases);
                        while (caseRs.next()) {
                    %>
                    <tr>
                        <td><%= caseRs.getString("chargesheet_number")%></td>
                        <td><img src="../Assets/Files/Casesheet/Proof/<%= caseRs.getString("chargesheet_attachment")%>" alt="Attachment"/></td>
                        <td><%= caseRs.getString("article_tags")%></td>
                        <td><%= caseRs.getString("chargesheet_title")%></td>
                        <td><%= caseRs.getString("chargesheet_content")%></td>
                        <td><%= caseRs.getString("section_name")%></td>
                        <td><%= caseRs.getString("subsection_name")%></td>
                        <td><%= caseRs.getString("category_name")%></td>
                        <td><%= caseRs.getString("subcategory_name")%></td>
                        <td>
                            <a href="ViewResponse.jsp?response=<%=caseRs.getString("chargesheet_id")%>" class="a">Proceed</a>
                        </td>
                    </tr>
                    <% }%>
                </table>
            </form>
        </div>
    </body>
</html>