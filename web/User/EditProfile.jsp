<%-- 
    Document   : EditProfile
    Created on : 3 Jan, 2025, 2:25:25 PM
    Author     : Jyothi
--%>
<%@ include file="Head.jsp" %>    
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Profile</title>
        <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
        <style>
            body {
                background: linear-gradient(135deg, #1e3c72, #2a5298);
                font-family: 'Poppins', sans-serif;
                margin: 0;
                padding: 0;
                display: flex;
                justify-content: center;
                align-items: center;
                min-height: 100vh;
            }
            .edit-container {
                width: 90%;
                max-width: 600px;
                padding: 40px;
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                border-radius: 20px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
                margin: 50px auto;
                animation: fadeIn 0.8s ease-in-out;
            }
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            .edit-container h1 {
                color: #fff;
                font-size: 32px;
                font-weight: 600;
                text-align: center;
                margin-bottom: 30px;
                letter-spacing: 2px;
                text-transform: uppercase;
                background: linear-gradient(90deg, #03e9f4, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            .edit-form {
                display: flex;
                flex-direction: column;
                gap: 20px;
            }
            .form-group {
                display: flex;
                flex-direction: column;
                gap: 8px;
            }
            .form-group label {
                color: #03e9f4;
                font-weight: 600;
                font-size: 16px;
            }
            .form-group input {
                padding: 12px;
                font-size: 14px;
                color: #fff;
                background: rgba(255, 255, 255, 0.05);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 10px;
                outline: none;
                transition: all 0.3s ease;
            }
            .form-group input:focus {
                border-color: #03e9f4;
                background: rgba(255, 255, 255, 0.1);
                box-shadow: 0 0 10px rgba(3, 233, 244, 0.5);
            }
            .submit-btn {
                padding: 12px;
                font-size: 16px;
                font-weight: 600;
                color: #fff;
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                border: none;
                border-radius: 25px;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            }
            .submit-btn:hover {
                background: linear-gradient(45deg, #1e3c72, #03e9f4);
                transform: translateY(-3px);
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
            }
            /* Responsive Design */
            @media (max-width: 768px) {
                .edit-container {
                    width: 95%;
                    padding: 20px;
                }
                .form-group label {
                    font-size: 14px;
                }
                .form-group input {
                    font-size: 12px;
                    padding: 10px;
                }
                .submit-btn {
                    font-size: 14px;
                    padding: 10px;
                }
            }
        </style>
        <%
            String selectQry = "select * from tbl_user where user_id = '" + session.getAttribute("uid") + "'";
            ResultSet rs = con.selectCommand(selectQry);
            rs.next();
            
            if (request.getParameter("btnEdit") != null) {
                String name = request.getParameter("txtName");
                String email = request.getParameter("txtEmail");
                String address = request.getParameter("txtAddress");
                String contact = request.getParameter("txtContact");

                String upQry = "update tbl_user set user_name = '" + name + "', user_email = '" + email + "', user_contact = '" + contact + "', user_address = '" + address + "' where user_id = '" + session.getAttribute("uid") + "'";

                if (con.executeCommand(upQry)) {
                    %>
                    <script>
                        alert("Profile Updated Successfully");
                        window.location = "EditProfile.jsp";
                    </script>
                    <%
                }
            }
        %>
    </head>
    <body>
        <div class="edit-container" style="margin-top: 150px;">
            <h1>Edit Profile</h1>
            <form class="edit-form" method="post">
                <div class="form-group">
                    <label for="txtName">Name</label>
                    <input type="text" id="txtName" name="txtName" value="<%=rs.getString("user_name")%>" required>
                </div>
                <div class="form-group">
                    <label for="txtEmail">Email</label>
                    <input type="email" id="txtEmail" name="txtEmail" value="<%=rs.getString("user_email")%>" required>
                </div>
                <div class="form-group">
                    <label for="txtAddress">Address</label>
                    <input type="text" id="txtAddress" name="txtAddress" value="<%=rs.getString("user_address")%>" required>
                </div>
                <div class="form-group">
                    <label for="txtContact">Contact</label>
                    <input type="text" id="txtContact" name="txtContact" value="<%=rs.getString("user_contact")%>" required>
                </div>
                <button type="submit" name="btnEdit" class="submit-btn">Save Changes</button>
            </form>
        </div>
    </body>
</html>

<%@ include file="Foot.jsp" %>