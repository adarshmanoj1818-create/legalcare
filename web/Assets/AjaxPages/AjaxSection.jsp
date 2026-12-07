<%@page import="java.sql.ResultSet"%>
<jsp:useBean class="DB.ConnectionClass" id="con"></jsp:useBean> 
<option value="">-----Select12233----</option>    
<%
String selectSection = "select * from tbl_section where subcategory_id  = '"+ request.getParameter("sectionId") +"'";
ResultSet rs = con.selectCommand(selectSection);
while(rs.next())
{
%>
<option value="<%=rs.getString("section_id")%>"><%=rs.getString("section_name")%></option>
<% } %>