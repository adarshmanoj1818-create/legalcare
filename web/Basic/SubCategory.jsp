<%-- 
    Document   : SubCategory
    Created on : 5 Dec, 2024, 12:18:00 PM
    Author     : Jyothi
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>SubCategory</title>

        <%
            if (request.getParameter("btnSubmit") != null) {

                String subcategory = request.getParameter("txtsubcategory");
                String category = request.getParameter("selcategory");

                String insertQry = "insert into tbl_subcategory(subcategory_name, category_id) values('" + subcategory + "', '" + category + "')";

                if (con.executeCommand(insertQry)) {
                    out.println("<script>alert('Inserted')</script>");
                }

            }
            if (request.getParameter("del") != null) {
                String deleteQry = "delete from tbl_subcategory where subcategory_id  = '" + request.getParameter("del") + "'";
                if (con.executeCommand(deleteQry)) {

                    out.println("<script>alert('Deleted')</script>");

                }

            }
        %>

    </head>
    <body>
        <h1 align="center">SubCategory</h1>
        <form action="" method="post">
            <table border="2" align="center">
                <tr>
                    <td> Category </td>
                    <td>
                        <select name="selcategory" id="selcategory">
                            <option>---Select---</option>
                            <%
                                String selectCategory = "select * from tbl_category";
                                ResultSet rs = con.selectCommand(selectCategory);
                                while (rs.next()) {
                            %>
                            <option value="<%= rs.getString("category_id")%>"><%= rs.getString("category_name")%></option>
                            <% } %>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>SubCategory</td>
                    <td><input type="text" name="txtsubcategory" id="txtsubcategory"></td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnSubmit" value="Submit"> 
                        <input type="reset" name="btnCancel" value="Cancel"> 
                    </td>
                </tr>
            </table>
                <br /><br />
                <table border="2" align="center">
                    <tr>
                        <td>Slno</td>
                        <td>Category</td>
                        <td>SubCategory</td>
                        <td>Action</td>         
                    </tr>
                    <%
                        int i = 0;
                        String selectData = "select * from tbl_subcategory s inner join tbl_category c on c.category_id  = s.category_id ";
                        ResultSet rs1 = con.selectCommand(selectData);
                        while (rs1.next()) {
                            i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><%=rs1.getString("category_name")%></td>
                        <td><%=rs1.getString("subcategory_name")%></td>
                        <td><a href="SubCategory.jsp?del=<%=rs1.getString("subcategory_id")%>">Delete</a></td>         
                    </tr>
                    <% }%>
                </table>
        </form>
    </body>
</html>



