<%
    // This file is the "Gatekeeper".
    // If someone visits /food/admin/, we instantly send them to the login page.
    response.sendRedirect("admin-login.jsp");
%>