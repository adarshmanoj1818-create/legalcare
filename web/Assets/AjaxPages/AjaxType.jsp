<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<option value="">-----Select----</option>    
<%
String selectType = "select * from tbl_type where associate_id  = '"+ request.getParameter("associateId") +"'";
ResultSet rs = con.selectCommand(selectType);
while(rs.next())
{
%>
<option value="<%=rs.getString("type_id")%>"><%=rs.getString("type_name")%></option>
<% } %>

