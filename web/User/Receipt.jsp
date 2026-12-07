<%-- 
    Document   : Receipt
    Created on : 15 Mar, 2025, 11:46:37 PM
    Author     : ASUS
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Service Receipt</title>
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
            .receipt {
                width: 350px;
                background: rgba(255, 255, 255, 0.1);
                backdrop-filter: blur(15px);
                border-radius: 20px;
                box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
                padding: 25px;
                margin: 50px auto;
                animation: fadeIn 0.8s ease-in-out;
                color: #fff;
                border: 2px dashed rgba(255, 255, 255, 0.2);
            }
            @keyframes fadeIn {
                from { opacity: 0; transform: translateY(-20px); }
                to { opacity: 1; transform: translateY(0); }
            }
            .shop-name {
                font-size: 24px;
                font-weight: 600;
                text-align: center;
                margin-bottom: 15px;
                background: linear-gradient(90deg, #03e9f4, #fff);
                -webkit-background-clip: text;
                -webkit-text-fill-color: transparent;
            }
            .info {
                text-align: center;
                font-size: 14px;
                margin-bottom: 20px;
                color: rgba(255, 255, 255, 0.8);
            }
            .receipt table {
                width: 100%;
                border-collapse: collapse;
                margin-bottom: 20px;
                font-size: 14px;
            }
            .receipt table th,
            .receipt table td {
                padding: 10px;
                text-align: left;
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }
            .receipt table th {
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                font-weight: 600;
                text-transform: uppercase;
            }
            .total {
                display: flex;
                justify-content: space-between;
                font-size: 18px;
                font-weight: 600;
                margin-bottom: 20px;
                color: #fff;
            }
            .buttons {
                display: flex;
                justify-content: space-between;
                margin-bottom: 20px;
            }
            .buttons button {
                padding: 10px 20px;
                font-size: 14px;
                font-weight: 600;
                background: linear-gradient(45deg, #03e9f4, #1e3c72);
                color: #fff;
                border: none;
                border-radius: 25px;
                cursor: pointer;
                transition: all 0.3s ease;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
            }
            .buttons button:hover {
                background: linear-gradient(45deg, #1e3c72, #03e9f4);
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(0, 0, 0, 0.3);
            }
            .thanks {
                font-size: 14px;
                text-align: center;
                color: rgba(255, 255, 255, 0.8);
            }
            @media (max-width: 768px) {
                .receipt {
                    width: 90%;
                    padding: 20px;
                }
                .shop-name {
                    font-size: 20px;
                }
                .info, .receipt table, .total, .thanks {
                    font-size: 12px;
                }
                .buttons button {
                    padding: 8px 15px;
                    font-size: 12px;
                }
            }
        </style>
        <%
            String selectEnquiry = "select * from tbl_enquiry";
            ResultSet rs = con.selectCommand(selectEnquiry);
            rs.next();
            
            String selectBooking = "select * from tbl_booking";
            ResultSet rsB = con.selectCommand(selectBooking);
            rsB.next();
            
            if(request.getParameter("btnSubmit") !=null)
            {
                String fee = request.getParameter("txtFee");
                String chargeSheetId = request.getParameter("response");
                
                String insertBooking = "insert into tbl_booking(booking_amount, booking_status, booking_date, user_id, chargesheet_id)values('"+ fee +"', 1, curdate(), '"+ session.getAttribute("uid") +"', '"+ chargeSheetId +"')";
                if(con.executeCommand(insertBooking))
                {
                    %>
                    <script>
                        alert("Booking Created");
                        window.location="Payment.jsp?bid=<%=rsB.getString("booking_id")%>";
                    </script>
                    <%
                }
            }
        %>
    </head>
    <body>
        <div class="receipt">
            <p class="shop-name">Invoice</p>
            <p class="info">
                1234 Market Street, Suite 101<br />
                City, State ZIP<br />
                Date: <%= new java.text.SimpleDateFormat("dd-MM-yyyy").format(new java.util.Date())%><br />
                Time: <%= new java.text.SimpleDateFormat("hh:mm a").format(new java.util.Date())%>
            </p>
            <form method="post">
                <table>
                    <thead>
                        <tr>
                            <th>Service</th>
                            <th>Hrs</th>
                            <th>Fee</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>Consultation</td>
                            <td>2</td>
                            <td>
                                <%=rs.getString("fee")%>
                                <input type="hidden" name="txtFee" value="<%=rs.getString("fee")%>">
                            </td>
                        </tr>
                    </tbody>
                </table>

                <div class="total">
                    <p>Total:</p>
                    <p>&#8377;<%= rs.getString("fee")%></p>
                </div>

                <div class="buttons">
                    <button type="button" onclick="window.print()">Download</button>
                    <button type="submit" name="btnSubmit">Pay</button>
                </div>
            </form>
            <p class="thanks">Thank you for choosing our services!</p>
        </div>

        <script>
            function downloadReceipt() {
                const element = document.querySelector('.receipt');
                const opt = {
                    margin: 0.5,
                    filename: 'Service_Receipt.pdf',
                    image: { type: 'jpeg', quality: 0.98 },
                    html2canvas: { scale: 2 },
                    jsPDF: { unit: 'in', format: 'letter', orientation: 'portrait' }
                };
                html2pdf().from(element).set(opt).save();
            }
        </script>
    </body>
</html>