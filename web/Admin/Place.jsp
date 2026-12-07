<%--
    Document   : Place
    Created on : 16 Jan, 2025, 3:17:15 PM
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
        <title>Place</title>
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
                margin: 0 auto;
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
                String place = request.getParameter("txtPlace");
                String district = request.getParameter("selDistrict");
                        
                String insertQry = "insert into tbl_place(place_name, district_id) values('" + place +"', '"+district +"')";
                if (con.executeCommand(insertQry)) {
                    out.println("<script>alert('Inserted')</script>");
                }
            }
            
            if (request.getParameter("delId") != null) {
                String deleteQry = "delete from tbl_place where place_id  = '" + request.getParameter("delId") + "'";
                if (con.executeCommand(deleteQry)) {
                    out.println("<script>alert('Deleted')</script>");
                }
            }
        %>
    </head>
    <body>
        <br/><br/><br/><br/><br/>
        <h1 align="center">Place</h1>
        <form method="post">
            <table border="1" align="center" class="form-table">
                <tr>
                    <td>District</td>
                    <td>
                        <select name="selDistrict" required>
                            <option>District</option>
                            <%
                                String district = "select * from tbl_district";
                                ResultSet rsc = con.selectCommand(district);
                                while (rsc.next()) {
                            %>
                            <option value="<%=rsc.getString("district_id")%>"><%=rsc.getString("district_name")%></option>
                            <% }%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Place</td>
                    <td>
                        <input type="text" name="txtPlace" id="txtPlace" required>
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
                    <td>District</td>
                    <td>Place</td>
                    <td colspan="2">Action</td>
                </tr>
                <%  
                    int i = 0;
                    String selectQry1 = "select * from tbl_place p inner join tbl_district d on d.district_id = p.district_id";
                    ResultSet rs = con.selectCommand(selectQry1);
                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("district_name")%></td>
                    <td><%=rs.getString("place_name")%></td>
                    <td><a href="Place.jsp?delId=<%=rs.getString("place_id")%>">Delete</a></td>
                </tr>
                <% }%>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>