<%-- 
    Document   : Enquiry
    Created on : 12 Mar, 2025, 7:36:06 AM
    Author     : ASUS
--%>
<%@ include file="Head.jsp" %> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Enquiry Form</title>
        <style>
            body {
                background: linear-gradient(135deg, #1e3c72, #2a5298);
                font-family: 'Poppins', sans-serif;
                display: flex;
                justify-content: center;
                align-items: center;
                margin: 0;
                min-height: 100vh;
            }
            .registration-box {
                width: 600px;
                padding: 40px;
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                border-radius: 20px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
                color: #fff;
                text-align: center;
                margin: 50px auto;
                animation: fadeIn 0.8s ease-in-out;
            }
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            .registration-box h1 {
                font-size: 32px;
                font-weight: 600;
                margin-bottom: 30px;
                letter-spacing: 2px;
                text-transform: uppercase;
                background: linear-gradient(90deg, #03e9f4, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            .registration-box table {
                width: 100%;
            }
            .registration-box table td {
                padding: 15px;
                font-size: 16px;
            }
            .registration-box input, 
            .registration-box select, 
            .registration-box textarea {
                width: 100%;
                padding: 12px;
                border-radius: 10px;
                border: 1px solid rgba(255, 255, 255, 0.3);
                background: rgba(255, 255, 255, 0.05);
                color: #fff;
                font-size: 16px;
                outline: none;
                transition: all 0.3s ease;
            }
            .registration-box input:hover,
            .registration-box input:focus,
            .registration-box textarea:hover,
            .registration-box textarea:focus {
                border-color: #03e9f4;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            }
            .registration-box select {
                appearance: none;
                -webkit-appearance: none;
                -moz-appearance: none;
                background: rgba(255, 255, 255, 0.05) url("data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAADIAAAAeCAYAAABuUU38AAAAGXRFWHRTb2Z0d2FyZQBBZG9iZSBJbWFnZVJlYWR5ccllPAAAAUxJREFUeNrM1sEJwkAQBdCsngXPHsQO9O5FS7AAMVYgdqAd2IGCDWgFnryLFQiCZ8EGnJUNimiyM/tnk4HNEAg/8y6ZmMRVqz9eUJvRaSbvutCZ347bXVJy/ZnvTmdJ862Me+hAbZCTs6GHpyUi1tTSvPnqTpoWZPUa7W7ncT3vK4h4zVejy8QzM3WhVUO8ykI6jOxoGA4ig3BLHcNFSCGqGAkig2yqgpEiMsjSfY9LxYQg7L6r0X6wS29YJiYQYecemY+wHrXD1+bklGhpAhBDeu/JfIVGxaAQ9sb8CI+CQSJ+QmJg0Ii/EE2MBiIXooHRQhRCkBhNhBcEhLkwf05ZCG8ICCOpk0MULmvDSY2M8UawIRExLIQIEgHDRoghihgRIgiigBEjgiFATBACAgFgghEwSAAGgoBCBBgYAg5hYKAIFYgHBo6w9RRgAFfy160QuV8NAAAAAElFTkSuQmCC") no-repeat 95% center;
                background-size: 12px;
                padding-right: 35px;
                cursor: pointer;
            }
            .registration-box select:hover,
            .registration-box select:focus {
                border-color: #03e9f4;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
                background-color: rgba(255, 255, 255, 0.1);
            }
            .registration-box select option {
                background: #1e3c72;
                color: #fff;
                padding: 10px;
            }
            .registration-box input[type="submit"], 
            .registration-box input[type="reset"] {
                width: 45%;
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                border: none;
                padding: 14px;
                font-size: 16px;
                font-weight: 600;
                color: #fff;
                cursor: pointer;
                border-radius: 25px;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
                margin: 0 10px;
            }
            .registration-box input[type="submit"]:hover, 
            .registration-box input[type="reset"]:hover {
                background: linear-gradient(45deg, #1e3c72, #03e9f4);
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
            }
            @media (max-width: 768px) {
                .registration-box {
                    width: 95%;
                    padding: 20px;
                }
                .registration-box h1 {
                    font-size: 24px;
                }
                .registration-box table td {
                    padding: 10px;
                    font-size: 14px;
                }
                .registration-box input, 
                .registration-box select, 
                .registration-box textarea {
                    font-size: 14px;
                    padding: 10px;
                }
                .registration-box input[type="submit"], 
                .registration-box input[type="reset"] {
                    width: 100%;
                    margin: 10px 0;
                }
            }
        </style>
        <%
            if (request.getParameter("btnSubmit") != null) {
                String caseNumber = request.getParameter("txtCaseNumber");
                String name = request.getParameter("txtName");
                String detail = request.getParameter("txtDetails");
                String selDistrict = request.getParameter("selDistrict");
                String selPlace = request.getParameter("selPlace");

                String insertQuery = "insert into tbl_enquiry(enquiry_case_number, name, enquiry_details, place_id, user_id) values('" + caseNumber + "', '" + name + "', '" + detail + "', '" + selPlace + "', '" + session.getAttribute("uid") + "')";
                if (con.executeCommand(insertQuery)) {
        %>
        <script>
            alert("Inserted");
            window.location = "Enquiry.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <div class="registration-box" style="margin-top: 150px;">
            <h1>Enquiry Form</h1>
            <form method="post">
                <table>
                    <tr>
                        <td>Enquiry Case Number</td>
                        <td><input type="text" name="txtCaseNumber" id="txtCaseNumber" readonly/></td>
                    </tr>
                    <tr>
                        <td>Name</td>
                        <td><input type="text" name="txtName" required/></td>
                    </tr>
                    <tr>
                        <td>Detail</td>
                        <td><textarea name="txtDetails" required></textarea></td>
                    </tr>
                    <tr>
                        <td>District</td>
                        <td>
                            <select name="selDistrict" id="selDistrict" onchange="getPlace(this.value)" required>
                                <option value="">Select District</option>
                                <%
                                    String selDistrict = "select * from tbl_district";
                                    ResultSet rsD = con.selectCommand(selDistrict);
                                    while (rsD.next()) {
                                %>
                                <option value="<%=rsD.getString("district_id")%>"><%=rsD.getString("district_name")%></option>
                                <% }%>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td>Place</td>
                        <td>
                            <select name="selPlace" id="selPlace" required>
                                <option value="">Select Place</option>
                            </select>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" align="center">
                            <input type="submit" name="btnSubmit" value="Submit">
                            <input type="reset" name="btnReset" value="Reset">
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </body>
    <script src="../Assets/JQ/jQuery.js"></script>
    <script>
                                function getPlace(did) {
                                    $.ajax({
                                        url: "../Assets/AjaxPages/AjaxPlace.jsp?did=" + did,
                                        success: function(html) {
                                            $("#selPlace").html(html);
                                        }
                                    });
                                }
                                function getSubCategory(sid) {
                                    $.ajax({
                                        url: "../Assets/AjaxPages/AjaxSubCategory.jsp?sid=" + sid,
                                        success: function(html) {
                                            $("#selSubCategory").html(html);
                                        }
                                    });
                                }
    </script>
    <script>
        function generateCaseNumber() {
            let caseNumber = "CASE" + Date.now();
            document.getElementById("txtCaseNumber").value = caseNumber;
        }

        window.addEventListener('load', generateCaseNumber);
    </script>
</html>

<%@ include file="Foot.jsp" %>