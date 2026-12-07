<%-- 
    Document   : ViewBooking
    Created on : 16 Mar, 2025, 1:02:57 PM
    Author     : ASUS
--%>
<%@ include file="Head.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Booking</title>
        <style>
            body {
                background: linear-gradient(135deg, #1e3c72, #2a5298);
                font-family: 'Poppins', sans-serif;
                
            }
            .container {
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
                animation: fadeIn 0.8s ease-in-out;
                width: 1500px;
            }
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            h1 {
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
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 150px;
                color: #fff;
            }
            th, td {
                padding: 5px;
                text-align: center;
                background: rgba(255, 255, 255, 0.05);
                border: none;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }
            th {
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                font-weight: 600;
                text-transform: uppercase;
            }
            tr {
                transition: background 0.3s ease;
            }
            tr:hover {
                background: rgba(255, 255, 255, 0.1);
            }
            img {
                width: 100px;
                height: 100px;
                object-fit: cover;
                border-radius: 10px;
                transition: transform 0.3s ease;
            }
            img:hover {
                transform: scale(1.05);
            }
            @media (max-width: 768px) {
                .container {
                    width: 95%;
                    padding: 20px;
                }
                th, td {
                    padding: 10px;
                    font-size: 14px;
                }
                img {
                    width: 80px;
                    height: 80px;
                }
            }
        </style>
    </head>
    <body>
        <div class="container">
            <form>
                <table>
                    <tr>
                        <th>SLNO</th>
                        <th>Photo</th>
                        <th>User Name</th>
                        <th>Charge Sheet</th>
                        <th>Amount</th>
                        <th>Date</th>
                    </tr>
                    <%
                        int i = 0;
                        String selectBooking = "select * from tbl_booking b inner join tbl_chargesheet c on c.chargesheet_id = b.chargesheet_id inner join tbl_user u on u.user_id = b.user_id ";
                        ResultSet rs = con.selectCommand(selectBooking);
                        while(rs.next())
                        {
                            i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td>
                            <% 
                                // Assuming there's a photo field in tbl_user; adjust the column name accordingly
                                String photo = rs.getString("user_photo"); // Replace "user_photo" with actual column name if exists
                                if(photo != null && !photo.isEmpty()) {
                            %>
                            <img src="../Assets/Files/User/Photo/<%=photo%>" alt="User Photo">
                            <% } %>
                        </td>
                        <td><%=rs.getString("user_name")%></td>
                        <td><%=rs.getString("chargesheet_content")%></td>
                        <td><%=rs.getString("booking_amount")%></td>
                        <td><%=rs.getString("booking_date")%></td>
                    </tr>
                    <% } %>
                </table>
            </form>
        </div>
    </body>
</html>