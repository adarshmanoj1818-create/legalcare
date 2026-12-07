<%-- 
    Document   : Enquiry
    Created on : 27 Feb, 2025, 11:10:46 PM
    Author     : ASUS
--%>
<%@ include file="Head.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Book Appointment</title>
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
            .appointment-container {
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
            .appointment-container h1 {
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
            .appointment-form {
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
            .form-group input,
            .form-group textarea {
                padding: 12px;
                font-size: 16px;
                font-weight: 400;
                letter-spacing: 1px;
                color: #e0e0e0;
                background: rgba(255, 255, 255, 0.05);
                border: 1px solid rgba(255, 255, 255, 0.2);
                border-radius: 10px;
                outline: none;
                transition: all 0.3s ease;
            }
            .form-group input:focus,
            .form-group textarea:focus {
                border-color: #03e9f4;
                background: rgba(255, 255, 255, 0.1);
                box-shadow: 0 0 10px rgba(3, 233, 244, 0.5);
            }
            .form-group input[readonly] {
                background: rgba(255, 255, 255, 0.02);
                color: #b0b0b0;
                cursor: not-allowed;
            }
            .form-group textarea {
                resize: vertical;
                min-height: 100px;
            }
            .form-group input::placeholder,
            .form-group textarea::placeholder {
                color: rgba(255, 255, 255, 0.5);
                font-style: italic;
                letter-spacing: 0.5px;
            }
            .form-buttons {
                display: flex;
                justify-content: center;
                gap: 20px;
                margin-top: 20px;
            }
            .form-buttons button {
                padding: 12px 25px;
                font-size: 16px;
                font-weight: 600;
                border: none;
                border-radius: 25px;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            }
            .submit-btn {
                color: #fff;
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
            }
            .submit-btn:hover {
                background: linear-gradient(45deg, #1e3c72, #03e9f4);
                transform: translateY(-3px);
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
            }
            /* Responsive Design */
            @media (max-width: 768px) {
                .appointment-container {
                    width: 95%;
                    padding: 20px;
                }
                .form-group label {
                    font-size: 14px;
                }
                .form-group input,
                .form-group textarea {
                    font-size: 14px;
                    padding: 10px;
                }
                .form-buttons button {
                    font-size: 14px;
                    padding: 10px 20px;
                }
            }
        </style>
        <%
            int newAppointmentId = 1001;
            if (con != null) { 
                String query = "SELECT MAX(appointment_number) FROM tbl_appointment";
                ResultSet rs = con.selectCommand(query);

                if (rs != null && rs.next()) { 
                    int lastId = rs.getInt(1);
                    if (lastId >= 1001) {
                        newAppointmentId = lastId + 1;
                    }
                } 
                if (rs != null) {
                    rs.close(); 
                }
            } else {
                out.println("Database connection error. Please check ConnectionClass.");
            }

            if (request.getParameter("btnSubmit") != null) {
                String appointmentId = request.getParameter("txtNumber");
                String appointment = request.getParameter("txtAppintment");
                String associate = request.getParameter("assign");
                

                String insertAppointment = "insert into tbl_appointment(appointment_number, appointment_details, associate_id, user_id) values('" + appointmentId + "', '" + appointment + "', '" + associate + "', '" + session.getAttribute("uid") + "')";
                if (con.executeCommand(insertAppointment)) {
        %>
        <script>
            alert("Appointment Booked Successfully");
            window.location = "AssignedAssociate.jsp";
        </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <div class="appointment-container" style="margin-top: 150px;">
            <h1>Book Appointment</h1>
            <form class="appointment-form" method="post">
                <div class="form-group">
                    <label for="txtNumber">Appointment Number</label>
                    <input type="text" id="txtNumber" name="txtNumber" value="<%=newAppointmentId%>" readonly>
                </div>
                <div class="form-group">
                    <label for="txtAppintment">Appointment Details</label>
                    <textarea id="txtAppintment" name="txtAppintment" placeholder="Enter appointment details" required></textarea>
                </div>
                <div class="form-buttons">
                    <button type="submit" name="btnSubmit" class="submit-btn">Submit</button>
                </div>
            </form>
        </div>
    </body>
</html>