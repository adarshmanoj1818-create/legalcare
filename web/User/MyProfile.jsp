<%-- 
    Document   : profile
    Created on : 30 Dec, 2024, 3:30:38 PM
    Author     : Jyothi
--%>
<%@ include file="Head.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>My Profile</title>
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
            .profile-container {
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
            .profile-container h1 {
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
            .profile-box {
                text-align: center;
            }
            .profile-img {
                width: 150px;
                height: 150px;
                border-radius: 50%;
                object-fit: cover;
                margin-bottom: 20px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.4);
                transition: transform 0.3s ease;
            }
            .profile-img:hover {
                transform: scale(1.05);
            }
            .profile-details {
                color: #fff;
                font-size: 16px;
                line-height: 1.8;
            }
            .profile-details p {
                margin: 10px 0;
                padding: 10px;
                background: rgba(255, 255, 255, 0.05);
                border-radius: 10px;
                display: flex;
                justify-content: space-between;
                align-items: center;
                transition: background 0.3s ease;
            }
            
            .profile-details strong {
                font-weight: 600;
                color: #03e9f4;
            }
            .action-buttons {
                margin-top: 30px;
            }
            .action-buttons a {
                text-decoration: none;
                color: #fff;
                font-weight: 600;
                padding: 12px 25px;
                margin: 0 10px;
                border-radius: 25px;
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            }
            .action-buttons a:hover {
                background: linear-gradient(45deg, #1e3c72, #03e9f4);
                transform: translateY(-3px);
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
            }
            /* Responsive Design */
            @media (max-width: 768px) {
                .profile-container {
                    width: 95%;
                    padding: 20px;
                }
                .profile-details {
                    font-size: 14px;
                }
                .action-buttons a {
                    padding: 10px 20px;
                    font-size: 14px;
                }
            }
        </style>
        <%
            String selectQry = "select * from tbl_user u inner join tbl_place p on p.place_id = u.place_id inner join tbl_district d on d.district_id = p.district_id where user_id = '" + session.getAttribute("uid") + "'";
            ResultSet rs = con.selectCommand(selectQry);
            rs.next();            
        %>
    </head>
    <body>
        <div class="profile-container" style="margin-top: 150px;">
            <h1>My Profile</h1>
            <div class="profile-box">
                <img src="../Assets/Files/User/Photo/<%=rs.getString("user_photo")%>" class="profile-img" alt="Profile Photo">
                <div class="profile-details">
                    <p><strong>Name:</strong> <%=rs.getString("user_name")%></p>
                    <p><strong>Email:</strong> <%=rs.getString("user_email")%></p>
                    <p><strong>Address:</strong> <%=rs.getString("user_address")%></p>
                    <p><strong>Contact:</strong> <%=rs.getString("user_contact")%></p>
                    <p><strong>Gender:</strong> <%=rs.getString("user_gender")%></p>
                </div>
                <div class="action-buttons">
                    <a href="EditProfile.jsp">Edit Profile</a>
                    <a href="ChangePassword.jsp">Change Password</a>
                </div>
            </div>
        </div>
    </body>
</html>

<%@ include file="Foot.jsp" %>