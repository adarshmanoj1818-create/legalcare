<%@ include file="Head.jsp" %>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Subsection</title>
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
                padding: 30px;
                margin: 20px auto;
                border-collapse: separate;
                border-spacing: 0 10px;
                width: 90%;
                max-width: 600px;
            }

            td {
                padding: 15px;
                color: #333;
            }

            td:first-child {
                background: linear-gradient(90deg, #ff8787, #ff6b6b);
                color: white;
                font-weight: 600;
                border-radius: 10px 0 0 10px;
                width: 40%;
            }

            td:not(:first-child) {
                background: #ffffff;
                border-radius: 0 10px 10px 0;
            }

            input[type="text"] {
                width: 90%;
                padding: 10px 15px;
                border: none;
                border-radius: 15px;
                background: #ffffff;
                color: #333;
                box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
                transition: all 0.3s ease;
            }

            input[type="text"]:focus {
                outline: none;
                box-shadow: 0 0 5px rgba(255,68,68,0.5);
                background: linear-gradient(45deg, #fff, #fffef0);
            }

            select {
                width: 100%;
                padding: 10px 15px;
                border: none;
                border-radius: 15px;
                background: #ffffff;
                color: #333;
                box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
                appearance: none;
                background-image: linear-gradient(45deg, transparent 50%, #ff8787 50%),
                                linear-gradient(135deg, #ff8787 50%, transparent 50%);
                background-position: calc(100% - 20px) center, calc(100% - 15px) center;
                background-size: 5px 5px, 5px 5px;
                background-repeat: no-repeat;
                cursor: pointer;
                transition: all 0.3s ease;
            }

            select:hover {
                box-shadow: inset 0 0 8px rgba(0,0,0,0.15);
            }

            select:focus {
                outline: none;
                box-shadow: 0 0 5px rgba(255,68,68,0.5);
                background: linear-gradient(45deg, #fff, #fffef0);
            }

            input[type="submit"], input[type="reset"] {
                padding: 12px 30px;
                margin: 0 15px;
                border: none;
                border-radius: 30px;
                text-decoration: none;
                transition: all 0.3s ease;
                font-weight: 600;
                box-shadow: 0 5px 15px rgba(0,0,0,0.2);
                cursor: pointer;
            }

            input[type="submit"] {
                background: linear-gradient(45deg, #ff8787, #ff4444);
                color: white;
            }

            input[type="submit"]:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(255,68,68,0.4);
            }

            input[type="reset"] {
                background: linear-gradient(45deg, #4ecdc4, #45b7d1);
                color: white;
            }

            input[type="reset"]:hover {
                transform: translateY(-3px);
                box-shadow: 0 8px 20px rgba(69,183,209,0.4);
            }

            .a {
                background: linear-gradient(45deg, #ff8787, #ff4444);
                color: white;
                padding: 8px 15px;
                border-radius: 20px;
                text-decoration: none;
                transition: all 0.3s ease;
                display: inline-block;
            }

            .a:hover {
                transform: translateY(-2px);
                box-shadow: 0 5px 15px rgba(255,68,68,0.4);
                color: white;
            }
        </style>
        <%
            if (request.getParameter("btnSubmit") != null) {
                String subsection = request.getParameter("txtSubsection");
                String section = request.getParameter("selSection");
                        
                String insertQry = "insert into tbl_subsection(subsection_name, section_id) values('" + subsection +"', '"+section +"')";
                if (con.executeCommand(insertQry)) {
                    out.println("<script>alert('Inserted')</script>");
                }
            }
            
            if (request.getParameter("delId") != null) {
                String deleteQry = "delete from tbl_subsection where subsection_id = '" + request.getParameter("delId") + "'";
                if (con.executeCommand(deleteQry)) {
                    out.println("<script>alert('Deleted')</script>");
                }
            }
        %>
    </head>
    <body>
        <br /><br /><br /><br />
        <h1 align="center">Subsection</h1>
        <form method="post">
            <table  align="center">
                <tr>
                    <td>Section</td>
                    <td>
                        <select name="selSection" required>
                            <option>Section</option>
                            <%
                                String section = "select * from tbl_section";
                                ResultSet rsc = con.selectCommand(section);
                                while (rsc.next()) {
                            %>
                            <option value="<%=rsc.getString("section_id")%>"><%=rsc.getString("section_name")%></option>
                            <% }%>
                        </select>
                    </td>
                </tr>
                <tr>
                    <td>Subsection</td>
                    <td>
                        <input type="text" name="txtSubsection" id="txtSubsection" required>
                    </td>
                </tr>
                <tr>
                    <td colspan="2" align="center">
                        <input type="submit" name="btnSubmit" id="btnSubmit" value="Submit">
                        <input type="reset" name="btnCancel" id="btnCancel" value="Cancel">
                    </td>
                </tr>
            </table>
            <br /><br /><br />
            <table  align="center">
                <tr>
                    <td>SlNo</td>
                    <td>Section</td>
                    <td>Subsection</td>
                    <td colspan="2">Action</td>
                </tr>
                <% 
                    int i = 0;
                    String selectQry1 = "select * from tbl_subsection l inner join tbl_section e on e.section_id = l.section_id ";
                    ResultSet rs = con.selectCommand(selectQry1);
                    while (rs.next()) {
                        i++;
                %>
                <tr>
                    <td><%=i%></td>
                    <td><%=rs.getString("section_name")%></td>
                    <td><%=rs.getString("subsection_name")%></td>
                    <td><a href="Subsection.jsp?delId=<%=rs.getString("subsection_id")%>" class="a">Delete</a></td>
                </tr>
                <% }%>
            </table>
        </form>
    </body>
</html>
<%@ include file="Foot.jsp" %>