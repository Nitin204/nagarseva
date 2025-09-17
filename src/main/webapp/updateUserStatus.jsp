<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // ✅ Ensure admin is logged in
    String adminEmail = (String) session.getAttribute("adminEmail");
    if(adminEmail == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    // ✅ Get POST parameters
    String idStr = request.getParameter("id");
    String newStatus = request.getParameter("status");

    if(idStr != null && newStatus != null){
        try{
            int userId = Integer.parseInt(idStr);

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nagarseva","root","root");
            PreparedStatement ps = con.prepareStatement("UPDATE users SET status=? WHERE id=?");
            ps.setString(1, newStatus);
            ps.setInt(2, userId);

            int updated = ps.executeUpdate();
            ps.close();
            con.close();

            if(updated > 0){
                response.sendRedirect("manageUsers.jsp?update=success");
            } else {
                response.sendRedirect("manageUsers.jsp?update=error");
            }

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("manageUsers.jsp?update=error");
        }
    } else {
        response.sendRedirect("manageUsers.jsp?update=error");
    }
%>
