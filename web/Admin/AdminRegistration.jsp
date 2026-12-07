<%-- 
    Document   : AdminRegistration
    Created on : 3 Dec, 2024, 1:52:43 AM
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
            String name = "";
            String email = "";
            String password = "";
            String adminEditID = "";

            if (request.getParameter("btnSubmit") != null) {
                name = request.getParameter("txtName");
                email = request.getParameter("txtEmail");
                password = request.getParameter("txtPwd");
                adminEditID = request.getParameter("txtID");

                if (adminEditID.equals("")) {
                    String selectQry = "insert into tbl_admin( admin_name, admin_email, admin_password) "
                            + "values('" + name + "', '" + email + "', '" + password + "')";

                    if (con.executeCommand(selectQry)) {
                        out.println("<script>alert('Inserted')</script>");
                    } else {
                        out.println("<script>alert('Insertion Failed')</script>");
                    }
                } else {

                    String upQry = "update tbl_admin set admin_name='" + name + "', admin_email='" + email + "', admin_password='" + password + "' where admin_id = '" + adminEditID + "'";

                    if (con.executeCommand(upQry)) {
                        out.println("<script>alert('Updated')</script>");
                    } else {
                        out.println("<script>alert('Updation Failed')</script>");
                    }

                }

            }

            if (request.getParameter("del") != null) {
                String deleteQry = "delete from tbl_admin where admin_id = '" + request.getParameter("del") + "'";
                if (con.executeCommand(deleteQry)) {

                    out.println("<script>alert('Deleted')</script>");

                }

            }

            String adminName = "", adminEmail = "", adminPwd = "", adminID = "";

            if (request.getParameter("editID") != null) {
                String seladmin = "select * from tbl_admin where admin_id = '" + request.getParameter("editID") + "'";
                ResultSet rsEdit = con.selectCommand(seladmin);
                rsEdit.next();
                adminName = rsEdit.getString("admin_name");
                adminEmail = rsEdit.getString("admin_email");
                adminPwd = rsEdit.getString("admin_password");
                adminID = rsEdit.getString("admin_id");
            }
            
            
            


        %>

    </head>
    <body>
        <form action='' method='post'>
            <h1 align="center">AdminRegistration</h1>
            <table border="1" align="center">
                <tr>
                    <td> AdminName </td>
                    <td>
                        <input type ='hidden' name='txtID' value="<%=adminID%>" id='txtID'/>
                        <input type ='text' name='txtName' value="<%=adminName%>" id='txtName'/>
                    </td>
                </tr>
                <tr>
                    <td> AdminEmail </td>
                    <td>
                        <input type='text' name='txtEmail'  value="<%=adminEmail%>"id='txtEmail'/>
                    </td>
                </tr>
                <tr>
                    <td> AdminPassword </td>
                    <td>
                        <input type='text' name='txtPwd' value="<%=adminPwd%>" id='txtPwd'/>
                    </td>
                </tr>
                <tr>
                    <td colspan='2' align='center'/>
                <input type='submit' name='btnSubmit' value='Submit'/>

                <input type='reset' name='btnCancel' value='Cancel' align='right'/>
                </td>
                </tr>
            </table>
            <br /><br /><br />
            <table border="1" align="center">
                <tr>
                    <td>SlNo</td>
                    <td>Name</td>
                    <td>Email</td>
                    <td>Password</td>
                    <td colspan="2">Action</td>
                </tr>
                <%                    int i = 0;
                    String selectQry1 = "select * from tbl_admin";
                    ResultSet rs = con.selectCommand(selectQry1);
                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("admin_name")%></td>
                    <td><%=rs.getString("admin_email")%></td>
                    <td><%=rs.getString("admin_password")%></td>
                    <td><a href="AdminRegistration.jsp?del=<%=rs.getString("admin_id")%>">Delete</a></td>
                    <td><a href="AdminRegistration.jsp?editID=<%=rs.getString("admin_id")%>">Edit</a></td>
                </tr>
                <% }%>
            </table>
        </form>  
    </body>
</html>
