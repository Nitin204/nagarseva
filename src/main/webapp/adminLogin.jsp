<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.*" %>
<%
    // Handle form submission
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String message = "";

    if(username != null && password != null){
        try{
            // 🔐 Hash the password using SHA-256
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update(password.getBytes());
            byte[] digest = md.digest();
            StringBuilder sb = new StringBuilder();
            for(byte b : digest){
                sb.append(String.format("%02x", b));
            }
            String hashedPassword = sb.toString();

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/nagarseva","root","root"
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM admin WHERE username=? AND password=?"
            );
            ps.setString(1, username);
            ps.setString(2, hashedPassword);

            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                // ✅ Set session for logged-in admin
                session.setAttribute("adminId", rs.getInt("id"));
                session.setAttribute("adminEmail", rs.getString("email"));
                response.sendRedirect("adminViewComplaints.jsp");
                return;
            } else {
                message = "❌ Invalid Username or Password!";
            }
            con.close();
        } catch(Exception e){
            message = "❌ Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login - Nagarseva</title>
<link rel="stylesheet" href="css/register.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>

<header class="site-header">
    <h1>Admin Login</h1>
    <p class="tagline">Manage Smart City Complaints</p>
</header>

<main class="container">
  <div class="card">
    <form method="post" action="adminLogin.jsp">
      <p>
        <label>Username:</label><br>
        <input type="text" name="username" required>
      </p>
      <p>
        <label>Password:</label><br>
        <input type="password" name="password" required>
      </p>
      <p>
        <button type="submit" class="btn">Login</button>
      </p>
    </form>

    <% if(!message.isEmpty()){ %>
        <p style="color:red;"><%= message %></p>
    <% } %>
  </div>
</main>



</body>
</html>
