<%--
    Document   : SubCategory
    Created on : 16 Jan, 2025, 2:53:20 PM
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
        <title>SubCategory</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f4f9;
                margin: 0;
                padding: 20px;
            }
            h1 {
                color: #333;
                text-align: center;
                margin-bottom: 30px;
                font-size: 2em;
            }
            table {
                width: 50%;
                margin: 20px auto;
                border-collapse: collapse;
                background-color: #fff;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            }
            td {
                padding: 12px;
                text-align: left;
                border: 1px solid #ddd;
            }
            tr:nth-child(even) {
                background-color: #f9f9f9;
            }
            tr:hover {
                background-color: #f1f1f1;
            }
            select, input[type="text"] {
                width: 100%;
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            input[type="submit"], input[type="reset"] {
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
                font-size: 1em;
            }
            input[type="submit"] {
                background-color: #4CAF50;
                color: white;
            }
            input[type="submit"]:hover {
                background-color: #45a049;
            }
            input[type="reset"] {
                background-color: #f44336;
                color: white;
                margin-left: 10px;
            }
            input[type="reset"]:hover {
                background-color: #da190b;
            }
            a {
                color: #ff4444;
                text-decoration: none;
            }
            a:hover {
                text-decoration: underline;
            }
            .form-table {
                margin-bottom: 40px;
            }
            .data-table {
                width: 70%;
            }
        </style>
        <%
            if (request.getParameter("btnSubmit") != null) {
                String SubCategory = request.getParameter("txtSubCategory");
                String category = request.getParameter("selCategory");
    
                String insertQry = "insert into tbl_subcategory(subcategory_name, category_id) values('" + SubCategory +"', '" + category +"')";
                if (con.executeCommand(insertQry)) {
                    out.println("<script>alert('Inserted')</script>");
                }
            }
            
            if (request.getParameter("delId") != null) {
                String deleteQry = "delete from tbl_subcategory where subcategory_id = '" + request.getParameter("delId") + "'";
                if (con.executeCommand(deleteQry)) {
                    out.println("<script>alert('Deleted')</script>");
                }
            }
        %>
    </head>
    <body>
        <br/><br/><br/><br/><br/><br/>
        <h1 align="center">SubCategory</h1>
        <form method="post">
            <table border="1" align="center" class="form-table">
                <tr>
                    <td>Category</td>
                    <td>
                        <select name="selCategory" required>
                            <option>Category</option>
                            <%
                                String category = "select * from tbl_category";
                                ResultSet rsc = con.selectCommand(category);
                                while (rsc.next()) {
                            %>
                            <option value="<%=rsc.getString("category_id")%>"><%=rsc.getString("category_name")%></option>
                            <% }%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>SubCategory</td>
                    <td>
                        <input type="text" name="txtSubCategory" id="txtSubCategory" required/>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnSubmit" id="btnSubmit" value="Submit">
                        <input type="reset" name="btnCancel" id="btnCancel" value="Cancel">
                    </td>
                </tr>
            </table>
            <br /><br /><br />
            <table border="1" align="center" class="data-table">
                <tr>
                    <td>SlNo</td>
                    <td>Category</td>
                    <td>SubCategory</td>
                    <td colspan="2">Action</td>
                </tr>
                <% 
                    int i = 0;
                    String selectQry1 = "select * from tbl_subcategory p inner join tbl_category d on d.category_id = p.category_id";
                    ResultSet rs = con.selectCommand(selectQry1);
                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("category_name")%></td>
                    <td><%=rs.getString("subcategory_name")%></td>
                    <td><a href="SubCategory.jsp?delId=<%=rs.getString("subcategory_id")%>">Delete</a></td>
                </tr>
                <% }%>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>