<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // ✅ Ensure admin is logged in
    String adminEmail = (String) session.getAttribute("adminEmail");
    if(adminEmail == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String idStr = request.getParameter("id");
    String status = request.getParameter("status");

    if(idStr != null && status != null){
        try{
            int id = Integer.parseInt(idStr);
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nagarseva","root","root");
            PreparedStatement ps = con.prepareStatement("UPDATE complaints SET status=? WHERE id=?");
            ps.setString(1, status);
            ps.setInt(2, id);
            int updated = ps.executeUpdate();
            ps.close();
            con.close();

            if(updated > 0){
                response.sendRedirect("adminViewComplaints.jsp?update=success");
            } else {
                response.sendRedirect("adminViewComplaints.jsp?update=error");
            }

        } catch(Exception e){
            e.printStackTrace();
            response.sendRedirect("adminViewComplaints.jsp?update=error");
        }
    } else {
        response.sendRedirect("adminViewComplaints.jsp?update=error");
    }
%>
