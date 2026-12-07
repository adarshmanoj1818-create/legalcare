<%
        response.setHeader("Cache-Control", "no-cache, no-store");
        if(session.getAttribute("hid") == null)
        {
            response.sendRedirect("../");
        }
%>