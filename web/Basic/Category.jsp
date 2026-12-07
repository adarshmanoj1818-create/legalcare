<%-- 
    Document   : Category
    Created on : 3 Dec, 2024, 2:58:14 AM
    Author     : Jyothi
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Category</title>
        <%
            String name="";
            String catEditID = "";
            String typeid="";

            if (request.getParameter("btnSubmit") != null) {
                 name = request.getParameter("txtName");
                catEditID = request.getParameter("txtID");
                if (catEditID.equals("")) {
                    String selectQry = "insert into tbl_category(  category_name) "
                            + "values('" + name + "')";

                    String InsertQry = "insert into tbl_category( category_name ) "
                            + "values('" + name + "')";

                    if (con.executeCommand(InsertQry)) {
                        out.println("<script>alert('Inserted')</script>");
                    } else {
                        out.println("<script>alert('Insertion Failed')</script>");
                    }

                } else {
                    String upQry = "update tbl_category set category_name='" + name + "' where category_id = '" + catEditID + "'";
                }
            }

            if (request.getParameter("del") != null) {
                String deleteQry = "delete from tbl_category where category_id = '" + request.getParameter("del") + "'";
                if (con.executeCommand(deleteQry)) {

                    out.println("<script>alert('Deleted')</script>");

                }

            }
            String categoryName = "";
            String categoryID = "";
            if (request.getParameter("editID") != null) {
                String selcat = "select * from tbl_category  where category_id= '" + request.getParameter("editID") + "'";
                ResultSet rsEdit = con.selectCommand(selcat);
                rsEdit.next();
                categoryName = rsEdit.getString("category_name");

                categoryID = rsEdit.getString("category_id");
            }


        %>


    </head>
    <body>
        <form action='' method='post'>
            <h1 align="center">Category</h1>
            <table border="1" align="center">
                <tr>
                    <td> CategoryName </td>
                    <td>
                        <input type ='hidden' name='txtID' value="<%= categoryID%>" id='txtID'/>
                        <input type ='text' name='txtName' value="<%=categoryName%>" id='txtName'/>

                    </td>
                </tr>
                <tr>
                <td colspan='2' align='center'/>
                <input type='submit' name='btnSubmit' value='Submit'/>
                <input type='reset' name='btnCancel' value='Cancel' align='right'/>
                </td>
                </tr>
            </table>
            <br />            
            <table border="1" align="center">
                <tr>

                    <td> category id </td>
                    <td> category name </td>
                    <td colspan="2" align="center"> Action</td>

                </tr>
                <%                    int i = 0;
                    String selectQry1 = "select * from tbl_category";
                    ResultSet rs = con.selectCommand(selectQry1);

                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("category_name")%></td>
                    <td><a href="Category.jsp?del=<%=rs.getString("category_id")%>">Delete</a></td>
                    <td><a href="Category.jsp?editID=<%=rs.getString("category_id")%>">Edit</a></td>

                </tr>


                <% }%>

        </form>

    </table>

</body>
</html>
