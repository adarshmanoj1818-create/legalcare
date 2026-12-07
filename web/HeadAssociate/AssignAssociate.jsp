<%-- 
    Document   : AssignAssociate.jsp
    Created on : Feb 25, 2025, 10:05:00 PM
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
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <title>Assign Associate</title>
        <%
            if (request.getParameter("deleteId") != null) {
                String deleteQuery = "delete from tbl_assign_associate where assign_associate_id  = '" + request.getParameter("deleteId") + "'";
                if (con.executeCommand(deleteQuery)) {
        %>
        <script>
            alert("Deleted");
            window.location = "AssignAssociate.jsp";
        </script>
        <%
                }
            }

        %>
        <style>
            /* Navbar visibility fix */
            body {
                font-family: Arial, sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #fff;
                text-align: center;
                padding: 20px;
                margin-top: 0; /* Changed from 80px to 0 */
            }

            /* Add styling for navbar container if needed */
            .navbar-container {
                position: relative;
                width: 100%;
                z-index: 1000;
            }

            /* Main content positioning */
            .main-content {
                margin-top: 20px;
                padding-top: 20px;
            }

            /* Enhanced Table Styling */
            table {
                width: 80%;
                margin: 25px auto;
                border-collapse: separate;
                border-spacing: 0;
                background: rgba(255, 255, 255, 0.2);
                color: #333;
                border-radius: 12px;
                overflow: hidden;
                box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
                transition: all 0.3s ease;
            }

            table:hover {
                transform: translateY(-5px);
                box-shadow: 0 12px 25px rgba(0, 0, 0, 0.3);
            }

            th {
                background: linear-gradient(135deg, #2575fc, #6a11cb);
                color: white;
                padding: 15px;
                font-weight: 600;
                text-transform: uppercase;
                letter-spacing: 1px;
                font-size: 14px;
                position: relative;
            }

            td {
                padding: 12px 15px;
                font-size: 15px;
                transition: background 0.3s ease;
            }

            tr:hover td {
                background-color: rgba(37, 117, 252, 0.1);
            }

            /* Form table specific */
            table:first-of-type {
                max-width: 600px;
            }

            /* Listing table specific */
            table:nth-of-type(2) {
                margin-top: 40px;
            }

            /* Improved form elements */
            select {
                width: 100%;
                padding: 12px;
                border: 1px solid #ddd;
                border-radius: 8px;
                font-size: 15px;
                box-shadow: inset 0 1px 3px rgba(0, 0, 0, 0.1);
                background: white;
                transition: all 0.3s;
            }

            select:focus {
                border-color: #2575fc;
                box-shadow: 0 0 0 3px rgba(37, 117, 252, 0.25);
                outline: none;
            }

            input[type="submit"] {
                background: linear-gradient(135deg, #2575fc, #6a11cb);
                color: white;
                padding: 12px 25px;
                border: none;
                border-radius: 8px;
                font-size: 16px;
                font-weight: 600;
                cursor: pointer;
                transition: all 0.3s;
                box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
                letter-spacing: 0.5px;
                text-transform: uppercase;
            }

            input[type="submit"]:hover {
                background: linear-gradient(135deg, #1a5bbd, #5a0dab);
                transform: translateY(-2px);
                box-shadow: 0 6px 15px rgba(0, 0, 0, 0.25);
            }

            /* Delete link styling */
            .a {
                color: #ff3860;
                text-decoration: none;
                font-weight: 600;
                position: relative;
                padding: 5px 10px;
                border-radius: 5px;
                transition: all 0.3s;
            }

            .a::after {
                content: '';
                position: absolute;
                width: 0;
                height: 2px;
                bottom: 0;
                left: 50%;
                background-color: #ff3860;
                transition: all 0.3s;
                transform: translateX(-50%);
            }

            .a {
                background-color: rgba(255, 56, 96, 0.1);
                text-decoration: none;
            }

            .a:hover::after {
                width: 80%;
            }

            /* Status message styling */
            #statusMessage {
                margin-top: 25px;
                padding: 15px;
                border-radius: 10px;
                background-color: rgba(255, 255, 255, 0.2);
                backdrop-filter: blur(5px);
                font-weight: 600;
                font-size: 18px;
                letter-spacing: 0.5px;
                transition: all 0.5s;
            }
        </style>
    </head>
    <body>
        <p style="margin-top: 100px;"></p>
        <form action="" method="post" id="assignForm">
            <table align="center">
                <tr>
                    <td> Associate </td>
                    <td>
                        <select name="selAssociate" id="selAssociate" onchange="getType(this.value)">
                            <option>Assign Associate</option>
                            <%                                String selectAssociate = "select * from tbl_associate";
                                ResultSet rs = con.selectCommand(selectAssociate);
                                while (rs.next()) {
                            %>
                            <option value="<%= rs.getString("associate_id")%>"><%= rs.getString("associate_name")%></option>
                            <% }%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Type</td>
                    <td>
                        <select name="selType" id="selType" onchange="assignAssociate()">
                            <option value="">Type</option>    
                        </select>

                </tr> 
                <tr>
                    <td>User</td>
                    <td>
                        <select name="selUser" id="selUser">
                            <option>User</option>
                            <%
                                String selectUser = "select * from tbl_user";
                                ResultSet rsU = con.selectCommand(selectUser);
                                while (rsU.next()) {
                            %>
                            <option value="<%= rsU.getString("user_id")%>"><%= rsU.getString("user_name")%></option>
                            <% }%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnSubmit" value="Assign">

                    </td>
                </tr>
            </table>         
            <table align="center">
                <tr>
                    <td>SlNO</td>
                    <td>Associate</td>
                    <td>Type</td>
                    <td>User</td>
                    <td>Action</td>
                </tr>
                <%
                    int i = 0;
                    String selectAssign = "select * from  tbl_assign_associate aa inner join tbl_type t on t.type_id = aa.type_id  inner join tbl_associate a on a.associate_id = t.associate_id inner join tbl_user u on u.user_id = aa.user_id where aa.head_associate_id  = '" + session.getAttribute("hid") + "'";
                    ResultSet rsA = con.selectCommand(selectAssign);
                    while (rsA.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rsA.getString("associate_name")%></td>
                    <td><%=rsA.getString("type_name")%></td>
                    <td><%=rsA.getString("user_name")%></td>
                    <td>
                        <a href="AssignAssociate.jsp?deleteId=<%=rsA.getString("assign_associate_id")%>" class="a">Delete</a>
                    </td>
                </tr>
                <% }%>
            </table>
        </form>


        <!-- Status Message Display -->
        <div id="statusMessage" style="text-align:center; color: green; font-weight: bold;"></div>


        <script src="../Assets/JQ/jQuery.js"></script>
        <script>
                            function getType(associateId)
                            {
                                $.ajax({
                                    url: "../Assets/AjaxPages/AjaxType.jsp?associateId=" + associateId,
                                    success: function(html) {
                                        $("#selType").html(html);

                                    }
                                });
                            }


                            $(document).ready(function() {
                                $("#assignForm").submit(function(event) {
                                    event.preventDefault(); // Prevent default form submission

                                    var associateId = $("#selAssociate").val();
                                    var typeId = $("#selType").val();
                                    var userId = $("#selUser").val();
                                    var btnSubmit = "Assign";

                                    if (!associateId || !typeId || !userId) {
                                        $("#statusMessage").html("Please select an associate and type.");
                                        return; // Stop execution if fields are empty
                                    }

                                    var formData = {
                                        associateId: associateId,
                                        typeId: typeId,
                                        userId: userId,
                                        btnSubmit: btnSubmit
                                    };

                                    console.log("Sending data:", formData); // Debugging

                                    $.ajax({
                                        url: "../Assets/AjaxPages/AjaxAssignAssociate.jsp",
                                        type: "POST",
                                        data: formData,
                                        success: function(response) {
                                            console.log("Response:", response); // Debugging
                                            $("#statusMessage").html(response);
                                        },
                                        error: function() {
                                            $("#statusMessage").html("Error assigning associate.");
                                        }
                                    });
                                });
                            });


        </script>                    
    </body>
</html>

<jsp:include page="Foot.jsp" />
