<%@ page import="java.sql.*" %>
<%@ page import="java.security.*" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
    request.setCharacterEncoding("UTF-8");

    String fullname = request.getParameter("username");
    String email = request.getParameter("email");
    String password = request.getParameter("password");

    if(fullname == null || fullname.isEmpty() || email == null || email.isEmpty() || password == null || password.isEmpty()){
        response.sendRedirect("addAdmin.jsp?error=empty");
        return;
    }

    // --- Hash password using SHA-256 ---
    String hashedPassword = "";
    try {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] hash = md.digest(password.getBytes("UTF-8"));
        StringBuilder sb = new StringBuilder();
        for(byte b : hash) {
            sb.append(String.format("%02x", b));
        }
        hashedPassword = sb.toString();
    } catch(Exception e){
        response.sendRedirect("addAdmin.jsp?error=exception");
        return;
    }

    Connection conn = null;
    PreparedStatement psCheck = null;
    PreparedStatement psInsert = null;

    String dbURL = "jdbc:mysql://localhost:3306/nagarseva";
    String dbUser = "root";
    String dbPass = "root";

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection(dbURL, dbUser, dbPass);

        // --- Check if email already exists ---
        String checkSql = "SELECT email FROM admin WHERE email=?";
        psCheck = conn.prepareStatement(checkSql);
        psCheck.setString(1, email);
        ResultSet rs = psCheck.executeQuery();
        if(rs.next()){
            response.sendRedirect("addAdmin.jsp?error=exists");
            return;
        }

        // --- Insert new admin ---
        String insertSql = "INSERT INTO admin (username, email, password) VALUES (?, ?, ?)";
        psInsert = conn.prepareStatement(insertSql);
        psInsert.setString(1, fullname);
        psInsert.setString(2, email);
        psInsert.setString(3, hashedPassword);

        int rows = psInsert.executeUpdate();
        if(rows > 0){
            response.sendRedirect("addAdmin.jsp?success=true");
        } else {
            response.sendRedirect("addAdmin.jsp?error=false");
        }

    } catch(Exception e){
        e.printStackTrace();
        response.sendRedirect("addAdmin.jsp?error=exception");
    } finally {
        if(psCheck != null) try { psCheck.close(); } catch(Exception e){}
        if(psInsert != null) try { psInsert.close(); } catch(Exception e){}
        if(conn != null) try { conn.close(); } catch(Exception e){}
    }
%>
