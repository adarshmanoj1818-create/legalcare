<%-- 
    Document   : AssociateRegistration
    Created on : 20 Jan, 2025, 10:39:25 AM
    Author     : Progressive
--%>
<jsp:include page="Head.jsp" />
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Associate</title>
        <style>
            body{
                background: #A4B2BF;
                font-family: Arial, sans-serif;
            }
            .registration-box {
                width: 600px;
                margin-top: 100px;
                margin-left: 300px;
                padding: 30px;
                background: rgba(0,0,0,.5);
                color: white;
                border-radius: 10px;
                box-shadow: 0 15px 25px rgba(0,0,0,.6);
            }
            .registration-box h1 {
                text-align: center;
                margin-bottom: 20px;
            }
            .registration-box table {
                width: 100%;
            }
            .registration-box table td {
                padding: 10px;
            }
            .registration-box input, .registration-box select, .registration-box textarea {
                width: 100%;
                padding: 8px;
                margin: 5px 0;
                border-radius: 5px;
                border: none;
                background: white;
                color: black;
            }
            .registration-box input[type="submit"], .registration-box input[type="reset"] {
                background: #03e9f4;
                border: none;
                padding: 10px;
                font-size: 16px;
                color: #fff;
                cursor: pointer;
                transition: 0.3s;
                border-radius: 5px;
            }
            .registration-box input[type="submit"]:hover, .registration-box input[type="reset"]:hover {
                background: #029dbb;
            }
            .error {
                color: red;
                font-size: 12px;
                display: none;
                margin-top: 5px;
            }
        </style>
    </head>
    <body>
        <div class="registration-box">
            <h1>Associate Registration</h1>
            <form method='post' enctype="multipart/form-data" action="../Assets/ActionPage/AssociateUploadAction.jsp" onsubmit="return validateForm()">
                <table>
                    <tr>
                        <td>Name</td>
                        <td>
                            <input type="text" name="txtname" id="txtname" required/>
                            <span class="error" id="nameError">Name should be 3-50 characters long and contain only letters</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Email</td>
                        <td>
                            <input type="email" name="txtemail" id="txtemail" required/>
                            <span class="error" id="emailError">Enter a valid email address</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Address</td>
                        <td>
                            <textarea name="txtaddress" id="txtaddress" rows="2" required></textarea>
                            <span class="error" id="addressError">Address should be 10-200 characters long</span>
                        </td>
                    </tr>
                    <tr>
                        <td>District</td>
                        <td>
                            <select name="selDistrict" id="selDistrict" onchange="getPlace(this.value)" required>
                                <option value="">District</option>
                                <% String selDistrict = "select * from tbl_district"; 
                                   ResultSet rsD = con.selectCommand(selDistrict); 
                                   while (rsD.next()) { %>
                                <option value="<%=rsD.getString("district_id")%>"><%=rsD.getString("district_name")%></option>
                                <% } %>
                            </select>
                            <span class="error" id="districtError">Please select a district</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Place</td>
                        <td>
                            <select name="selPlace" id="selPlace" required>
                                <option value="">Place</option>
                            </select>
                            <span class="error" id="placeError">Please select a place</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Photo</td>
                        <td>
                            <input type="file" name="flePhoto" id="flePhoto" required/>
                            <span class="error" id="photoError">Please upload a valid photo (JPG/PNG)</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Proof</td>
                        <td>
                            <input type="file" name="fleProof" id="fleProof" required/>
                            <span class="error" id="proofError">Please upload a valid proof (PDF/JPG/PNG)</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Category</td>
                        <td>
                            <select name="selCategory" id="selCategory" onchange="getSubCategory(this.value)" required>
                                <option value="">Category</option>
                                <% String selCategory = "select * from tbl_category"; 
                                   ResultSet rsC = con.selectCommand(selCategory); 
                                   while (rsC.next()) { %>
                                <option value="<%=rsC.getString("category_id")%>"><%=rsC.getString("category_name")%></option>
                                <% } %>
                            </select>
                            <span class="error" id="categoryError">Please select a category</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Sub-Category</td>
                        <td>
                            <select name="selSubCategory" id="selSubCategory" required>
                                <option value="">Sub-Category</option>
                            </select>
                            <span class="error" id="subCategoryError">Please select a sub-category</span>
                        </td>
                    </tr>
                    <tr>
                        <td>Password</td>
                        <td>
                            <input type="password" name="txtPassword" id="txtPassword" required/>
                            <span class="error" id="passwordError">Password must be 8-20 characters with letters, numbers, and special characters</span>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="2" align="center">
                            <input type="submit" name="btnSubmit" value="Submit">
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </body>
    <script src="../Assets/JQ/jQuery.js"></script>
    <script>
        function validateForm() {
            let isValid = true;
            $('.error').hide();

            // Name validation
            const name = $('#txtname').val();
            if (!/^[a-zA-Z\s]{3,50}$/.test(name)) {
                $('#nameError').show();
                isValid = false;
            }

            // Email validation
            const email = $('#txtemail').val();
            if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                $('#emailError').show();
                isValid = false;
            }

            // Address validation
            const address = $('#txtaddress').val();
            if (address.length < 10 || address.length > 200) {
                $('#addressError').show();
                isValid = false;
            }

            // District validation
            if ($('#selDistrict').val() === "") {
                $('#districtError').show();
                isValid = false;
            }

            // Place validation
            if ($('#selPlace').val() === "") {
                $('#placeError').show();
                isValid = false;
            }

            // Photo validation
            const photo = $('#flePhoto').val();
            const photoExt = photo.split('.').pop().toLowerCase();
            if (!['jpg', 'jpeg', 'png'].includes(photoExt)) {
                $('#photoError').show();
                isValid = false;
            }

            // Proof validation
            const proof = $('#fleProof').val();
            const proofExt = proof.split('.').pop().toLowerCase();
            if (!['pdf', 'jpg', 'jpeg', 'png'].includes(proofExt)) {
                $('#proofError').show();
                isValid = false;
            }

            // Category validation
            if ($('#selCategory').val() === "") {
                $('#categoryError').show();
                isValid = false;
            }

            // Sub-Category validation
            if ($('#selSubCategory').val() === "") {
                $('#subCategoryError').show();
                isValid = false;
            }

            // Password validation
            const password = $('#txtPassword').val();
            if (!/^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,20}$/.test(password)) {
                $('#passwordError').show();
                isValid = false;
            }

            return isValid;
        }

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
</html>