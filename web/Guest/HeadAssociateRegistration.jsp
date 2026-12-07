<%-- 
    Document   : AssociateRegistration
    Created on : 20 Jan, 2025, 10:01:16 AM
    Author     : ASUS
--%>
<jsp:include page="Head.jsp" />
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Head Associate Registration</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #2c3e50, #4ca1af);
                display: flex;
                justify-content: center;
                align-items: center;
                margin: 0;
            }

            .registration-box {
                background: #ffffff;
                padding: 40px;
                border-radius: 10px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.2);
                width: 600px;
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
                color: #333;
            }

            .input-box input, .input-box textarea {
                width: 100%;
                padding: 10px;
                border: 1px solid #ccc;
                border-radius: 5px;
                font-size: 14px;
                box-sizing: border-box;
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

            .error {
                color: #e74c3c;
                font-size: 12px;
                display: none;
                margin-top: 5px;
            }
        </style>
    </head>
    <body>
        <div class="registration-box" style="margin-top:100px">
            <h2>Head Associate Registration</h2>
            <form method='post' enctype="multipart/form-data" action="../Assets/ActionPage/HeadAssociateUploadAction.jsp" onsubmit="return validateForm()">
                <div class="input-box">
                    <label>Name</label>
                    <input type="text" name="txtname" id="txtname" required />
                    <span class="error" id="nameError">Name should be 3-50 characters long and contain only letters</span>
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
                    <label>Photo</label>
                    <input type="file" name="flePhoto" id="flePhoto" required />
                    <span class="error" id="photoError">Please upload a valid photo (JPG/PNG)</span>
                </div>
                <div class="input-box">
                    <label>Proof</label>
                    <input type="file" name="fleProof" id="fleProof" required />
                    <span class="error" id="proofError">Please upload a valid proof (PDF/JPG/PNG)</span>
                </div>
                <div class="input-box">
                    <label>Password</label>
                    <input type="password" name="txtPassword" id="txtPassword" required>
                    <span class="error" id="passwordError">Password must be 8-20 characters with letters, numbers, and special characters</span>
                </div>
                <div class="btn-container">
                    <input type="submit" name="btnSubmit" value="Submit" class="btn-submit">
                    <input type="reset" name="btnReset" value="Cancel" class="btn-reset">
                </div>
            </form>
        </div>

        <script>
            function validateForm() {
                let isValid = true;
                // Reset all error messages
                document.querySelectorAll('.error').forEach(error => error.style.display = 'none');

                // Name validation
                const name = document.getElementById('txtname').value;
                if (!/^[a-zA-Z\s]{3,50}$/.test(name)) {
                    document.getElementById('nameError').style.display = 'block';
                    isValid = false;
                }

                // Email validation
                const email = document.getElementById('txtemail').value;
                if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(email)) {
                    document.getElementById('emailError').style.display = 'block';
                    isValid = false;
                }

                // Address validation
                const address = document.getElementById('txtaddress').value;
                if (address.length < 10 || address.length > 200) {
                    document.getElementById('addressError').style.display = 'block';
                    isValid = false;
                }

                // Photo validation
                const photo = document.getElementById('flePhoto').value;
                const photoExt = photo.split('.').pop().toLowerCase();
                if (!['jpg', 'jpeg', 'png'].includes(photoExt)) {
                    document.getElementById('photoError').style.display = 'block';
                    isValid = false;
                }

                // Proof validation
                const proof = document.getElementById('fleProof').value;
                const proofExt = proof.split('.').pop().toLowerCase();
                if (!['pdf', 'jpg', 'jpeg', 'png'].includes(proofExt)) {
                    document.getElementById('proofError').style.display = 'block';
                    isValid = false;
                }

                // Password validation
                const password = document.getElementById('txtPassword').value;
                if (!/^(?=.*[A-Za-z])(?=.*\d)(?=.*[!@#$%^&*])[A-Za-z\d!@#$%^&*]{8,20}$/.test(password)) {
                    document.getElementById('passwordError').style.display = 'block';
                    isValid = false;
                }

                return isValid;
            }
        </script>
    </body>
</html>