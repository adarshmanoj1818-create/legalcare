<%-- 
    Document   : Place
    Created on : 5 Dec, 2024, 11:08:29 AM
    Author     : Jyothi
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Place</title>
        <%
            if (request.getParameter("btnSubmit") != null) {

                String place = request.getParameter("txtplace");
                String district = request.getParameter("selDistrict");

                String inserQry = "insert into tbl_place(place_name, district_id) values('" + place + "', '" + district + "')";
                if (con.executeCommand(inserQry)) {
                    out.println("<script>alert('Inserted')</script>");
                }

            }
            
            
       
            if (request.getParameter("del") != null) {
                String deleteQry = "delete from tbl_place where place_id  = '" + request.getParameter("del") + "'";
                if (con.executeCommand(deleteQry)) {

                    out.println("<script>alert('Deleted')</script>");

                }

            }
        %>
    </head>
    <body>
        <h1 align="center">Place</h1>
        <form action="" method="post">
            <table border="2" align="center">
                <tr>
                    <td>District</td>
                    <td>
                        <select name="selDistrict" id="selDistrict">
                            <option>---Select---</option>
                            <%
                                String selectDistrict = "select * from tbl_district";
                                ResultSet rs = con.selectCommand(selectDistrict);
                                while (rs.next()) {
                            %>
                            <option value="<%= rs.getString("district_id")%>"><%= rs.getString("district_name")%></option>
                            <% } %>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Place</td>
                    <td><input type="text" name="txtplace" id="txtplace"></td>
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
                    <td>District</td>
                    <td>Place</td>
                    <td>Action</td>         
                </tr>
                <%
                    int i = 0;
                    String selectData = "select * from tbl_place p inner join tbl_district d on d.district_id  = p.district_id";
                    ResultSet rs1 = con.selectCommand(selectData);
                    while (rs1.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs1.getString("district_name")%></td>
                    <td><%=rs1.getString("place_name")%></td>
                    <td><a href="Place.jsp?del=<%=rs1.getString("place_id")%>">Delete</a></td>         
                </tr>
                <% }%>
            </table>
        </form>
    </body>
</html>
