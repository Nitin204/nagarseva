<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.*" %>
<%
    // ✅ Check login session
    Integer userId = (Integer) session.getAttribute("id");
    if(userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String message = "";

    // ✅ Handle profile update form submission
    if("POST".equalsIgnoreCase(request.getMethod())) {
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if(email != null && password != null && !email.isEmpty() && !password.isEmpty()) {
            try {
                // Hash password using SHA-256
                MessageDigest md = MessageDigest.getInstance("SHA-256");
                md.update(password.getBytes());
                byte[] digest = md.digest();
                StringBuilder sb = new StringBuilder();
                for(byte b : digest) sb.append(String.format("%02x", b));
                String hashedPassword = sb.toString();

                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/nagarseva","root","root"
                );
                PreparedStatement ps = con.prepareStatement(
                    "UPDATE users SET email=?, password=? WHERE id=?"
                );
                ps.setString(1, email);
                ps.setString(2, hashedPassword);
                ps.setInt(3, userId);

                int rows = ps.executeUpdate();
                if(rows > 0){
                    message = "✅ Profile updated successfully!";
                    session.setAttribute("email", email);
                } else {
                    message = "❌ Failed to update profile.";
                }
                con.close();
            } catch(Exception e) {
                message = "❌ Error: " + e.getMessage();
            }
        } else {
            message = "❌ Email and Password cannot be empty.";
        }
    }

    // ✅ Fetch current user info
    String fullname = "", email = "";
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/nagarseva","root","root"
        );
        PreparedStatement ps = con.prepareStatement(
            "SELECT fullname, email FROM users WHERE id=?"
        );
        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            fullname = rs.getString("fullname");
            email = rs.getString("email");
        }
        con.close();
    } catch(Exception e){
        message = "❌ Error fetching profile: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Profile - Nagarseva</title>
<link rel="stylesheet" href="css/addComplaint.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
.email{
 padding: 12px;
  border-radius: 8px;
  border: 1px solid #ffdd57;
  outline: none;
  width: 100%;
  box-sizing: border-box;
}
.password{padding: 12px;
  border-radius: 8px;
  border: 1px solid #ffdd57;
  outline: none;
  width: 100%;
  box-sizing: border-box;}
</style>
</head>
<body>

<div class="dashboard-wrapper">

  <!-- Sidebar -->
  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Nagarseva</h2>
    <ul class="sidebar-menu">
      <li><a href="addComplaint.jsp"><i class="fa-solid fa-plus"></i> New Complaint</a></li>
      <li><a href="viewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a href="trackStatus.jsp"><i class="fa-solid fa-spinner"></i> Track Status</a></li>
      <li><a class="active" href="profile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <!-- Main content -->
  <main class="dashboard-content">
    <header class="site-header">
      <h1>Your Profile</h1>
      <p class="tagline">View and update your account details</p>
    </header>

    <div class="form-card">
      <% if(!message.isEmpty()) { %>
          <p style="color:lime;"><%= message %></p>
      <% } %>

      <form method="post">
        <label>Full Name</label>
        <input type="text" name="fullname" value="<%= fullname %>" readonly>

        <label>Email</label>
        <input class="email" type="email" name="email" value="<%= email %>" required>

       <label >Password</label>
        <input class="password" type="password" name="password" placeholder="Enter password" required>
 
        <label >New Password</label>
        <input class="password" type="password" name="password" placeholder="Enter new password" required>

        <button  type="submit" class="btn">Update Profile</button>
      </form>
    </div>
  </main>

</div>

</body>
</html>
