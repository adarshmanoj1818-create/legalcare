<%-- 
    Document   : AjaxSubsection
    Created on : Feb 3, 2025, 9:40:07 PM
    Author     : psst
--%>

<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<option value="">-----Select----</option>    
<%
String selectSubsection = "select * from tbl_subsection where section_id  = '"+ request.getParameter("sid") +"'";
ResultSet rs = con.selectCommand(selectSubsection);
while(rs.next())
{
%>
<option value="<%=rs.getString("subsection_id")%>"><%=rs.getString("subsection_name")%></option>
<% } %>
