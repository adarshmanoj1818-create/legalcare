<%-- 
    Document   : AssignedAssociate
    Created on : 27 Feb, 2025, 6:07:38 PM
    Author     : ASUS
--%>

<%@ include file="Head.jsp" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title>Assigned Associate</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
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
        .registration-box {
            width: 90%;
            max-width: 1200px;
            padding: 40px;
            background: rgba(255, 255, 255, 0.05);
            backdrop-filter: blur(15px);
            border-radius: 20px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
            margin: 50px auto;
            animation: fadeIn 1s ease-in-out;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-20px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .registration-box h1 {
            color: #fff;
            font-size: 28px;
            font-weight: 600;
            text-align: center;
            margin-bottom: 30px;
            letter-spacing: 1.5px;
            text-transform: uppercase;
        }
        .table-container {
            overflow-x: auto;
            border-radius: 10px;
            background: rgba(255, 255, 255, 0.1);
            padding: 20px;
        }
        .registration-box table {
            width: 100%;
            border-collapse: collapse;
            color: #fff;
        }
        .registration-box th, .registration-box td {
            padding: 15px;
            text-align: center;
            font-size: 14px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.2);
            transition: background 0.3s ease;
        }
        .registration-box th {
            background: rgba(3, 233, 244, 0.2);
            text-transform: uppercase;
            letter-spacing: 1px;
            font-weight: 600;
        }
        .registration-box td {
            background: rgba(255, 255, 255, 0.05);
        }
        
        .registration-box img {
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease;
        }
        .registration-box img:hover {
            transform: scale(1.1);
        }
        .registration-box a {
            text-decoration: none;
            color: #03e9f4;
            font-weight: 600;
            padding: 8px 15px;
            border-radius: 20px;
            background: rgba(3, 233, 244, 0.1);
            transition: all 0.3s ease;
        }
        
        /* Responsive Design */
        @media (max-width: 768px) {
            .registration-box {
                width: 95%;
                padding: 20px;
            }
            .registration-box th, .registration-box td {
                font-size: 12px;
                padding: 10px;
            }
        }
    </style>
</head>
<body>
    <div class="registration-box" style="margin-top: 150px;">
        <h1>Assigned Associates</h1>
        <div class="table-container">
            <form>
                <table>
                    <tr>
                        <th>SLNO</th>
                        <th>Photo</th>
                        <th>Name</th>
                        <th>Type</th>
                        <th>Email</th>
                        <th>Address</th>
                        <th>District</th>
                        <th>Place</th>
                        <th>Action</th>
                    </tr>
                    <%
                        int i = 0;
                        String selAssignAssociate = "select * from tbl_assign_associate aso inner join tbl_type t on t.type_id = aso.type_id inner join tbl_associate a on a.associate_id = t.associate_id inner join tbl_place p on p.place_id = a.place_id inner join tbl_district d on d.district_id = p.district_id";
                        ResultSet rsA = con.selectCommand(selAssignAssociate);
                        while (rsA.next()) {
                            i++;
                    %>
                    <tr>
                        <td><%=i%></td>
                        <td><img src="../Assets/Files/Associate/Photo/<%=rsA.getString("associate_photo")%>" width="80" height="80" alt="Associate Photo"/></td>
                        <td><%=rsA.getString("associate_name")%></td>
                        <td><%=rsA.getString("type_name")%></td>
                        <td><%=rsA.getString("associate_email")%></td>
                        <td><%=rsA.getString("associate_address")%></td>
                        <td><%=rsA.getString("district_name")%></td>
                        <td><%=rsA.getString("place_name")%></td>
                        <td>
                            <a href="Appointment.jsp?assign=<%=rsA.getString("assign_associate_id")%>">Take&nbsp;Appointment</a>
                        </td>
                    </tr>
                    <% } %>
                </table>
            </form>
        </div>
    </div>
</body>
</html>