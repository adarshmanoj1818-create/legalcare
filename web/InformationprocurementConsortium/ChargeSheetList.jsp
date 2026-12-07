<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Reference Case</title>
        <style>
            body {
                background: linear-gradient(45deg, #ff6b6b, #4ecdc4, #45b7d1);
                background-size: 200% 200%;
                animation: gradientBG 15s ease infinite;
                font-family: Arial, sans-serif;
            }

            @keyframes gradientBG {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
            }

            h1 {
                color: #ff4444;
                text-align: center;
                margin-bottom: 40px;
                font-weight: 800;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            }

            table {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.2);
                padding: 20px;
                width: 90%;
                margin: 0 auto;
                border-collapse: separate;
                border-spacing: 0;
            }

            th {
                background: linear-gradient(90deg, #ff8787, #ff6b6b);
                color: white;
                padding: 15px;
                font-weight: 600;
            }

            td {
                padding: 15px;
                color: #333;
                background: #ffffff;
                border-bottom: 1px solid rgba(0,0,0,0.1);
            }

            tr:last-child td {
                border-bottom: none;
            }

            .a {
                background: linear-gradient(45deg, #4ecdc4, #45b7d1);
                color: white;
                padding: 8px 15px;
                border-radius: 20px;
                text-decoration: none;
                transition: all 0.3s ease;
                display: inline-block;
            }

            .a:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(69,183,209,0.4);
                color: white;
            }

            img {
                border-radius: 10px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
                object-fit: cover;
            }
        </style>
    </head>
    <%
        if(request.getParameter("addChargeSheet") !=null)
        {
            String updateChargeSheet =  "update tbl_chargesheet set chargesheet_status = 1 where chargesheet_id  = '"+ request.getParameter("addChargeSheet") +"'";
            out.println(updateChargeSheet);
            
            if(con.executeCommand(updateChargeSheet))
            {
    %>
    <script>
        alert("ReferenceCaseAdded");
        window.location="AddReferenceCase.jsp"
    </script>
    <%
}
}
    %>
    <body>
        <br /><br /><br /><br /><br /><br />
        <h2 align="center">CaseSheet Records</h2>
        <form method="post" >
            <table border="1" align="center">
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
                    // Query to fetch CaseSheet records
                    String fetchCases = "SELECT * FROM tbl_chargesheet ch inner join tbl_subsection su on ch.subsection_id = su.subsection_id inner join tbl_section s on s.section_id = su.section_id inner join tbl_subcategory sc on sc.subcategory_id = s.subcategory_id inner join tbl_category c on c.category_id = sc.category_id where ch.chargesheet_status = 0";
                    ResultSet caseRs = con.selectCommand(fetchCases);

                    while (caseRs.next()) {
                %>
                <tr>
                    <td><%= caseRs.getString("chargesheet_number")%></td>
                    <td><img src="../Assets/Files/Casesheet/Proof/<%= caseRs.getString("chargesheet_attachment")%>" width="100" height="100"/></td>
                    <td><%= caseRs.getString("article_tags")%></td>
                    <td><%= caseRs.getString("chargesheet_title")%></td>
                    <td><%= caseRs.getString("chargesheet_content")%></td>
                    <td><%= caseRs.getString("section_name")%></td>
                    <td><%= caseRs.getString("subsection_name")%></td>
                    <td><%= caseRs.getString("category_name")%></td>
                    <td><%= caseRs.getString("subcategory_name")%></td>
                    <td>
                        <a href="ChargeSheetList.jsp?addChargeSheet=<%=caseRs.getString("chargesheet_id")%>" class="a">Add Reference</a>
                    </td>
                </tr>
                <% }%>
            </table>
        </form>

        <script src="../Assets/JQ/jQuery.js"></script>
        <script>
            function getCategory(cid) {
                if (cid) {
                    $.ajax({
                        url: "../Assets/AjaxPages/AjaxSubCategory.jsp?cid=" + cid,
                        success: function(html) {
                            $("#selSubCategory").html(html);
                        }
                    });
                } else {
                    $("#selSubCategory").html('<option value="">---Select---</option>');
                }
            }
        </script>                   
    </body>
</html>
<%@ include file="Foot.jsp" %>
