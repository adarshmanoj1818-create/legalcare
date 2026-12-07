<%-- 
    Document   : EditProfile
    Created on : Jan 22, 2025, 9:37:38 PM
    Author     : psst
--%>
<jsp:include page="Head.jsp" />
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Profile</title>
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #fff;
                text-align: center;
                margin: 0;
                padding: 0;
            }
            .profile-container {
                width: 50%;
                margin: 50px auto;
                background: rgba(255, 255, 255, 0.2);
                padding: 20px;
                box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.2);
                border-radius: 10px;
                backdrop-filter: blur(10px);
                margin-top: 100px; 
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            td {
                padding: 12px;
                border-bottom: 1px solid rgba(255, 255, 255, 0.3);
            }
            input[type="text"] {
                width: 90%;
                padding: 8px;
                border-radius: 5px;
                border: none;
                outline: none;
            }
            .btn-container input {
                background: #ff7eb3;
                color: white;
                padding: 12px 18px;
                border: none;
                border-radius: 25px;
                font-weight: bold;
                cursor: pointer;
                transition: 0.3s;
            }
            .btn-container input:hover {
                background: #ff5277;
                transform: scale(1.1);
            }
            h1 {
                margin-bottom: 20px;
            }
        </style>
        <%
            String selectQry = "select * from tbl_head_associate where head_associate_id = '" + session.getAttribute("hid") + "'";
            ResultSet rs = con.selectCommand(selectQry);
            rs.next();
            
            if (request.getParameter("btnEdit") != null) {
                String name = request.getParameter("txtName");
                String email = request.getParameter("txtEmail");
                String address = request.getParameter("txtAddress");
                
                String upQry = "update tbl_head_associate set head_associate_name= '" + name + "', head_associate_email = '" + email + "', head_associate_address= '" + address + "' where head_associate_id = '"+ session.getAttribute("hid") +"'";
                
                if (con.executeCommand(upQry)) {
        %>
                    <script>
                        alert("Updated");
                        window.location="EditProfile.jsp";
                    </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <div class="profile-container">
            <form action="" method="post">
                <table>
                    <tr>
                        <td><b>Name</b></td>
                        <td><input type="text" name="txtName" value="<%=rs.getString("head_associate_name")%>"/></td>
                    </tr>
                    <tr>
                        <td><b>Email</b></td>
                        <td><input type="text" name="txtEmail" value="<%=rs.getString("head_associate_email")%>"/></td>
                    </tr>
                    <tr>
                        <td><b>Address</b></td>
                        <td><input type="text" name="txtAddress" value="<%=rs.getString("head_associate_address")%>"/></td>
                    </tr>
                    <tr>
                        <td colspan="2" class="btn-container">
                            <input type="submit" name="btnEdit" value="Update Profile"/>
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </body>
</html>
<jsp:include page="Foot.jsp" />