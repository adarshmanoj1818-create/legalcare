<%-- 
    Document   : District
    Created on : 3 Dec, 2024, 3:50:15 AM
    Author     : Jyothi
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <%

            if (request.getParameter("btnSubmit") != null) {
                String name = request.getParameter("txtName");

                String selectQry = "insert into tbl_district( district_name) "
                        + "values('" + name + "')";

                if (con.executeCommand(selectQry)) {
                    out.println("<script>alert('Inserted')</script>");
                }
            }

            if (request.getParameter("did") != null) {
                String deleteQry = "delete from tbl_district where district_id = '" + request.getParameter("did") + "'";
                if (con.executeCommand(deleteQry)) {

                    out.println("<script>alert('Deleted')</script>");

                }
            }


        %>

    </head>
    <body>
        <form action='' method='post'>
            <h1 align="center">District</h1>
            <table border="1" align="center">
                <tr>
                    <td> District Name</td>
                    <td>
                        <input type='text' name='txtName' id='txtName'/>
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

                    <td> District id </td>
                    <td> District name </td>
                    <td> Action </td>
                </tr>
                <%            int i = 0;
                    String selectQry1 = "select * from tbl_district";
                    ResultSet rs = con.selectCommand(selectQry1);
                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("district_name")%></td>
                    <td><a href="District.jsp?did=<%=rs.getString("district_id")%>">Delete</a></td>
                </tr>
                <% }%>
            </table>
        </form>

    </body>
</html>

