<%-- 
    Document   : AjaxDistrict
    Created on : 30 Dec, 2024, 12:44:48 PM
    Author     : Jyothi
--%>

<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<option value="">Select District</option>    
<%
String selectDistrict = "select * from tbl_district where place_id= '"+ request.getParameter("did") +"'";
ResultSet rs = con.selectCommand(selectDistrict);
while(rs.next())
{
%>
<option value="<%=rs.getString("district_id")%>"><%=rs.getString("district_name")%></option>
<% } %>
