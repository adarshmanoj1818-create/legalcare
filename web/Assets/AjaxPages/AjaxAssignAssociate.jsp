<%-- 
    Document   : AssignAssociate
    Created on : 27 Feb, 2025, 11:12:09 AM
    Author     : ASUS
--%>
<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 


<%

    String associateId = request.getParameter("associateId");
    String typeId = request.getParameter("typeId");
    String sessionHeadId = (String) session.getAttribute("hid");
    String btnSubmit = request.getParameter("btnSubmit");
    String userId = request.getParameter("userId");
    
    out.println(userId);
    
    
    
    if (btnSubmit != null && btnSubmit.equals("Assign") && associateId != null && typeId != null && userId != null) {
         String insertQuery = "INSERT INTO tbl_assign_associate (type_id, head_associate_id, user_id, assign_associate_status) VALUES ('"+ typeId +"', '"+ userId +"', '"+sessionHeadId+"', 1)";
         if(con.executeCommand(insertQuery))
         {
         %>
         <script>
             alert("Inserted");
             window.location="AssignAssociate.jsp";
         </script>
         <%
         }
    }
%>