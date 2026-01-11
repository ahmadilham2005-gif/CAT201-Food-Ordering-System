<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Destroy the session
    session.removeAttribute("adminObj");
    session.invalidate();

    // Redirect back to login page
    response.sendRedirect("admin-login.jsp?msg=Logged out successfully");
%>