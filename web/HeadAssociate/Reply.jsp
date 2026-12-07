<%-- 
    Document   : Reply.jsp
    Created on : 13 Mar, 2025, 12:31:06 PM
    Author     : ASUS
--%>
<jsp:include page="Head.jsp" />
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean>
<%@page import="java.sql.ResultSet"%>
<%
    if (request.getParameter("btnSubmit") != null) {
        String reply = request.getParameter("txtReply");
        String enquiryId = request.getParameter("enquiryId"); 
        String fee = request.getParameter("txtAmount"); 
        

        String upQry = "update tbl_enquiry set enquiry_reply = '" + reply + "', enquiry_case_status = 2, fee = '"+ fee +"',  head_associate_id  = '"+ session.getAttribute("hid") +"'  WHERE enquiry_id  = '"+ enquiryId +"'";
        if (con.executeCommand(upQry)) {
%>
<script>
    alert("Inserted");
    window.location = "ViewEnquiry.jsp";
</script>
<%
        }
    }
%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Reply</title>
        <style>
            body {
                font-family: 'Poppins', sans-serif;
                background: linear-gradient(135deg, #667eea, #764ba2);
                color: #fff;
                text-align: center;
                margin: 0;
                padding: 0;
            }
            .profile-container {
                width: 50%;
                margin: 50px auto;
                background: rgba(255, 255, 255, 0.2);
                padding: 20px;
                box-shadow: 0px 0px 15px rgba(0, 0, 0, 0.2);
                border-radius: 10px;
                backdrop-filter: blur(10px);
                margin-top: 100px;  
            }
            table {
                width: 100%;
                border-collapse: collapse;
            }
            td {
                padding: 12px;
                border-bottom: 1px solid rgba(255, 255, 255, 0.3);
            }
            img {
                border-radius: 50%;
                border: 4px solid #fff;
            }
            .btn-container input[type="submit"] {
                display: inline-block;
                margin: 10px;
                padding: 12px 18px;
                text-decoration: none;
                background: #ff7eb3;
                color: white;
                border-radius: 25px;
                font-weight: bold;
                transition: 0.3s;
                border: none;
                cursor: pointer;
            }
            .btn-container input[type="submit"]:hover {
                background: #ff5277;
                transform: scale(1.1);
            }
            h1 {
                margin-bottom: 20px;
            }
            textarea, input[type="text"] {
                width: 100%;
                padding: 8px;
                border-radius: 5px;
                border: none;
                background: rgba(255, 255, 255, 0.9);
                color: #333;
            }
            textarea {
                resize: vertical;
                height: 100px;
            }
        </style>
    </head>
    <body>
        <div class="profile-container">
            <h1>Reply</h1>
            <form action="" method="post">
                <table>
                    <tr>
                        <td>Reply</td>
                        <input type="hidden" name="enquiryId" value="<%=request.getParameter("replyId") %>">
                        <td><textarea name="txtReply" id="txtReply" required></textarea></td>
                    </tr>
                    <tr>
                        <td>Consultation Fee</td>
                        <td><input type="text" name="txtAmount" id="txtAmount" required /></td>
                    </tr>
                    <tr>
                        <td colspan="2" class="btn-container">
                            <input type="submit" name="btnSubmit" id="btnSubmit" value="Reply">
                        </td>
                    </tr>
                </table>
            </form>
        </div>
    </body>
</html>
<jsp:include page="Foot.jsp" />