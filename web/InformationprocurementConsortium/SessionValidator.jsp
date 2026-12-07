<%
        response.setHeader("Cache-Control", "no-cache, no-store");
        if(session.getAttribute("lid") == null)
        {
            response.sendRedirect("../");
        }
%>