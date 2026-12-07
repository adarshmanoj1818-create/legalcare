<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Request</title>
        <style>
            body {
                background: linear-gradient(45deg, #ff6b6b, #4ecdc4, #45b7d1);
                background-size: 200% 200%;
                animation: gradientBG 15s ease infinite;
                font-family: Arial, sans-serif;
            }

            @keyframes gradientBG {
                0% { background-position: 0% 50%; }
                50% { background-position: 100% 50%; }
                100% { background-position: 0% 50%; }
            }

            h1 {
                color: #ff4444;
                text-align: center;
                margin-bottom: 40px;
                font-weight: 800;
                text-shadow: 2px 2px 4px rgba(0,0,0,0.1);
            }

            table {
                background: rgba(255, 255, 255, 0.95);
                border-radius: 20px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.2);
                padding: 20px;
                width: 90%;
                margin: 0 auto;
                border-collapse: separate;
                border-spacing: 0;
            }

            th {
                background: linear-gradient(90deg, #ff8787, #ff6b6b);
                color: white;
                padding: 15px;
                font-weight: 600;
            }

            td {
                padding: 15px;
                color: #333;
                background: #ffffff;
                border-bottom: 1px solid rgba(0,0,0,0.1);
            }

            tr:last-child td {
                border-bottom: none;
            }

            .a {
                background: linear-gradient(45deg, #4ecdc4, #45b7d1);
                color: white;
                padding: 8px 15px;
                border-radius: 20px;
                text-decoration: none;
                transition: all 0.3s ease;
                display: inline-block;
            }

            .a:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(69,183,209,0.4);
                color: white;
            }

            img {
                border-radius: 10px;
                box-shadow: 0 2px 5px rgba(0,0,0,0.1);
                object-fit: cover;
            }
        </style>
        <%
            if(request.getParameter("confirm") !=null)
            {
                String updateRequest = "update tbl_request set request_status = 1, legalpool_id = '"+ session.getAttribute("lid") +"' where request_id  = '"+ request.getParameter("confirm") +"'";
                if(con.executeCommand(updateRequest))
                {
        %>
                <script>
                    alert("Request Accepted");
                    window.location="AcceptedRequest.jsp";
                </script>
        <%
                }
            }
        %>
    </head>
    <body>
        <br /><br /><br /><br /><br />

        <h1 align="center">View Request</h1>
        <form>
            <table  align="center">
                <tr>
                    <th>SLNO</th>
                    <th>Associate</th>
                    <th>Associate Photo</th>
                    <th>Category</th>
                    <th>Sub-Category</th>
                    <th>Content</th>
                    <th>Action</th>
                </tr>
                <%
                    int i = 0;
                    String selectRequest = "select * from tbl_request r inner join tbl_subcategory s on r.subcategory_id = s.subcategory_id inner join tbl_category c on c.category_id = s.category_id inner join tbl_associate a on a.associate_id = r.associate_id where request_status = 0";
                    ResultSet rs = con.selectCommand(selectRequest);
                    while(rs.next())
                    {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("associate_name")%></td>
                    <td><img src="../Assets/Files/Associate/Photo/<%=rs.getString("associate_photo")%>" height="100" width="100"/></td>
                    <td><%=rs.getString("category_name")%></td>
                    <td><%=rs.getString("subcategory_name")%></td>
                    <td><%=rs.getString("request_content")%></td>
                    <td><a href="ViewRequest.jsp?confirm=<%=rs.getString("request_id")%>" class="a">Accept</a></td>
                </tr>
                <% } %>            
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>