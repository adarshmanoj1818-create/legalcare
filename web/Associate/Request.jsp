<%-- 
    Document   : Request
    Created on : 2 Mar, 2025, 2:16:46 PM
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
        <title>Request</title>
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
                width: 50%;
                margin: 0 auto;
                border-collapse: collapse;
                background-color: #f5f6f5;
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.3);
                border-radius: 12px;
                overflow: hidden;
            }
            td {
                padding: 18px;
                font-size: 1.2em;
                color: #2c3e50;
            }
            tr:nth-child(even) {
                background-color: #e8ecef;
            }
            tr:nth-child(odd) {
                background-color: #f5f6f5;
            }
            select, textarea {
                width: 100%;
                padding: 10px;
                font-size: 1em;
                border: 2px solid #2c3e50;
                border-radius: 5px;
                box-sizing: border-box;
                font-family: 'Georgia', serif;
                transition: border-color 0.3s ease;
            }
            select:focus, textarea:focus {
                border-color: #d4af37;
                outline: none;
            }
            textarea {
                height: 100px;
                resize: vertical;
            }
            input[type="submit"] {
                background-color: #2c3e50;
                color: #fff;
                padding: 12px 25px;
                border: none;
                border-radius: 8px;
                font-size: 1.1em;
                cursor: pointer;
                transition: background-color 0.3s ease, transform 0.2s ease;
            }
            input[type="submit"]:hover {
                background-color: #d4af37;
                transform: translateY(-2px);
            }
            .button-row {
                text-align: center;
                padding: 25px;
            }
        </style>
        <%
            if (request.getParameter("btnSubmit") != null) {
                String content = request.getParameter("txtContent");
                String subCategory = request.getParameter("selSubCategory");
                String appointmentId = request.getParameter("AppointmentId");

                String insertQuery = "insert into tbl_request(request_content, subcategory_id, appointment_id, associate_id) values('" + content + "', '" + subCategory + "', '" + appointmentId + "', '" + session.getAttribute("asid") + "')";

                if (con.executeCommand(insertQuery)) {
        %>
                    <script>
                        alert("Requested");
                        window.location = "Request.jsp";
                    </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <br/><br/><br/><br/>
        <h1>Request</h1>
        <form method="post">
            <table border="0">
                <tr>
                    <td><b>Category</b></td>
                    <td>
                        <select name="selCategory" onchange="getCategory(this.value)">
                            <option value="">Category</option>
                            <%
                                String selCategory = "select * from tbl_category";
                                ResultSet rs = con.selectCommand(selCategory);
                                while (rs.next()) {
                            %>
                            <option value="<%=rs.getString("category_id")%>"><%=rs.getString("category_name")%></option>
                            <% } %>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td><b>Sub-Category</b></td>
                    <td>
                        <select name="selSubCategory" id="selSubCategory" required>
                            <option value="">Sub-Category</option>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td><b>Content</b></td>
                    <td><textarea name="txtContent" placeholder="Enter request details" required></textarea></td>
                </tr>
                <tr>
                    <td colspan="2" class="button-row">
                        <input type="submit" name="btnSubmit" id="btnSubmit" value="Submit Request"/>
                    </td>
                </tr>
            </table>
        </form>
        <script src="../Assets/JQ/jQuery.js"></script>
        <script>
            function getCategory(cid) {
                $.ajax({
                    url: "../Assets/AjaxPages/AjaxCategory.jsp?cid=" + cid,
                    success: function(html) {
                        $("#selSubCategory").html(html);
                    }
                });
            }
        </script> 
    </body>
</html>
<%@ include file="Foot.jsp" %>