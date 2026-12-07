<%-- 
    Document   : NewUser
    Created on : 3 Dec, 2024, 1:52:43 AM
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
        <title>User Registration</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: #A4B2BF;
                display: flex;
                justify-content: center;
                align-items: center;
                height: 50px;
                margin-top: 700px;
            }

            .registration-box {
                background: #ffffff;
                padding: 40px;
                border-radius: 10px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
                width: 500px;
                text-align: center;
            }

            .registration-box h2 {
                margin-bottom: 20px;
                color: #333;
            }

            .input-box {
                margin-bottom: 20px;
                text-align: left;
            }

            .input-box label {
                display: block;
                font-weight: 600;
                margin-bottom: 5px;
            }

            .input-box input, .input-box textarea, .input-box select {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 14px;
            }

            .input-box input[type="radio"] {
                width: auto;
                margin-right: 10px;
            }

            .btn-container {
                display: flex;
                justify-content: space-between;
            }

            .btn-container input {
                width: 48%;
                padding: 10px;
                border: none;
                border-radius: 5px;
                font-size: 16px;
                cursor: pointer;
                color: #fff;
            }

            .btn-submit {
                background: #27ae60;
            }

            .btn-submit:hover {
                background: #219150;
            }

            .btn-reset {
                background: #c0392b;
            }

            .btn-reset:hover {
                background: #a93226;
            }
            /* Previous styles remain the same */
            .error {
                color: red;
                font-size: 12px;
                margin-top: 5px;
                display: none;
            }
            .input-box {
                position: relative;
            }
        </style>
    </head>
    <body>
        <div class="registration-box">
            <h2>User Registration</h2>
            <form method='post' enctype="multipart/form-data" action="../Assets/ActionPage/UserUploadAction.jsp" onsubmit="return validateForm()">
                <div class="input-box">
                    <label>Name</label>
                    <input type="text" name="txtname" id="txtname" required />
                    <span class="error" id="nameError">Name should be 3-50 characters long and contain only letters</span>
                </div>
                <div class="input-box">
                    <label>Contact</label>
                    <input type="text" name="txtContact" id="txtContact" required />
                    <span class="error" id="contactError">Enter a valid 10-digit phone number</span>
                </div>
                <div class="input-box">
                    <label>Email</label>
                    <input type="email" name="txtemail" id="txtemail" required>
                    <span class="error" id="emailError">Enter a valid email address</span>
                </div>
                <div class="input-box">
                    <label>Address</label>
                    <textarea name="txtaddress" id="txtaddress" rows="2" required></textarea>
                    <span class="error" id="addressError">Address should be 10-200 characters long</span>
                </div>
                <div class="input-box">
                    <label>Gender</label>
                    <input type="radio" name="gender" value="Male" id="male">Male
                    <input type="radio" name="gender" value="Female" id="female">Female
                    <span class="error" id="genderError">Please select a gender</span>
                </div>
                <div class="input-box">
                    <label>Proof</label>
                    <input type="file" name="fileProof" id="fileProof" required />
                    <span class="error" id="proofError">Please upload a valid proof (PDF/JPG/PNG)</span>
                </div>
                <div class="input-box">
                    <label>Photo</label>
                    <input type="file" name="filePhoto" id="filePhoto" required />
                    <span class="error" id="photoError">Please upload a valid photo (JPG/PNG)</span>
                </div>
                <div class="input-box">
                    <label>District</label>
                    <select name="selDistrict" id="selDistrict" onchange="getPlace(this.value)" required>
                        <option value="">District</option>
                        <% String selectDistrict = "select * from tbl_district";
                            ResultSet rs = con.selectCommand(selectDistrict);
                            while (rs.next()) {%>
                        <option value="<%= rs.getString("district_id")%>"><%= rs.getString("district_name")%></option>
                        <% }%>
                    </select>
                    <span class="error" id="districtError">Please select a district</span>
                </div>
                <div class="input-box">
                    <label>Place</label>
                    <select name="selPlace" id="selPlace" required>
                        <option value="">Place</option>
                    </select>
                    <span class="error" id="placeError">Please select a place</span>
                </div>
                <div class="input-box">
                    <label>Password</label>
                    <input type="text" name="txtPassword" id="txtPassword" required>
                    <span class="error" id="passwordError">Password must be 8-20 characters with letters, numbers, and special characters</span>
                </div>
                <div class="btn-container">
                    <input type="submit" name="btnsubmit" value="Submit" class="btn-submit">
                    <input type="reset" name="btnreset" value="Reset" class="btn-reset">
                </div>
            </form>
        </div>

        <script src="../Assets/JQ/jQuery.js"></script>
        <script>
                        function validateForm() {
                        let
                                isValid = true;
                                // Reset all error messages
                                $('.error').hide();
                                // Name validation
                                const name = $('#txtname').val();
                                if (!/^[a-zA-Z\s]{3,50}$/.test(name)) {
                        $('#nameError').show();
                                isValid = false;
                        }

                        // Contact validation
                        const contact = $('#txtContact').val();
                                if (!/^\d{10}$/.test(contact)) {
                        $('#contactError').show();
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

                        // Gender validation
                        if (!$('#male').is(':checked') && !$('#female').is(':checked')) {
                        $('#genderError').show();
                                isValid = false;
                        }

                        // File validation
                        const proof = $('#fileProof').val();
                                const proofExt = proof.split('.').pop().toLowerCase();
                                if (!['pdf', 'jpg', 'jpeg', 'png'].includes(proofExt)) {
                        $('#proofError').show();
                                isValid = false;
                        }

                        const photo = $('#filePhoto').val();
                                const photoExt = photo.split('.').pop().toLowerCase();
                                if (!['jpg', 'jpeg', 'png'].includes(photoExt)) {
                        $('#photoError').show();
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

                        // Password validation
                        const password = $('#txtPassword').val();
                                if (!/^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,20}$/.test(password)) {
                        $('#passwordError').show();
                                isValid = false;
                        }

        </script>
        <script>
            function getPlace(did) {
            $.ajax({
            url: "../Assets/AjaxPages/AjaxPlace.jsp?did=" + did,
                    success: function(html) {
                    $("#selPlace").html(html);
                    }
            });
            }
        </script>
    </body>
</html>