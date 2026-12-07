<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>District</title>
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
            input[type="text"] {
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
                width: 60%;
            }
        </style>
        <%
            if (request.getParameter("btnSubmit") != null) {
                String district = request.getParameter("txtDistrict");
                String hid = request.getParameter("hiddenId");
                 
                if (hid == "" || hid == null) {
                    String insertQry = "insert into tbl_district(district_name) values('" + district +"')";
                    if (con.executeCommand(insertQry)) {
                        out.println("<script>alert('Inserted')</script>");
                    }
                } else {
                    String updateQry = "update tbl_district set district_name = '" + district + "' where district_id = '" + hid + "'";
                    if (con.executeCommand(updateQry)) {
                        out.println("<script>alert('Updated')</script>");
                    }
                }
            }
            if (request.getParameter("delId") != null) {
                String deleteQry = "delete from tbl_district where district_id = '" + request.getParameter("delId") + "'";
                if (con.executeCommand(deleteQry)) {
                    out.println("<script>alert('Deleted')</script>");
                }
            }
            String eId = "";
            String eName = "";
            if (request.getParameter("editId") != null) {
                String selDistrict = "select * from tbl_district where district_id = '" + request.getParameter("editId") + "'";
                ResultSet rsEdit = con.selectCommand(selDistrict);
                if (rsEdit.next()) {
                    eId = rsEdit.getString("district_id");
                    eName = rsEdit.getString("district_name");
                }
            }
        %>
    </head>
    <body>
        <br/><br/><br/><br/><br/>
        <form method="post">
            <h1 align="center">District</h1>
            <table border="1" align="center" class="form-table">
                <tr>
                    <td>District</td>
                    <td>
                        <input type="text" name="txtDistrict" id="txtDistrict" value="<%=eName%>" required/>
                        <input type="hidden" name="hiddenId" id="hiddenId" value="<%=eId%>"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnSubmit" id="btnSubmit" value="Submit"/>
                        <input type="reset" name="btnCancel" id="btnCancel" value="Cancel"/>  
                    </td>
                </tr>
            </table>
            <table border="1" align="center" class="data-table">
                <tr>
                    <td>SlNo</td>
                    <td>District Name</td>
                    <td colspan="2">Action</td>
                </tr>
                <% 
                    int i = 0;
                    String selectQry1 = "select * from tbl_district";
                    ResultSet rs = con.selectCommand(selectQry1);
                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("district_name")%></td>
                    <td><a href="District.jsp?delId=<%=rs.getString("district_id")%>">Delete</a></td>
                    <td><a href="District.jsp?editId=<%=rs.getString("district_id")%>">Edit</a></td>
                </tr>
                <% }%>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>