<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<option value="">-----Select----</option>    
<%
String selectSubcategory = "select * from tbl_subcategory where category_id  = '"+ request.getParameter("sid") +"'";
ResultSet rs = con.selectCommand(selectSubcategory);
while(rs.next())
{
%>
<option value="<%=rs.getString("subcategory_id")%>"><%=rs.getString("subcategory_name")%></option>
<% } %>

