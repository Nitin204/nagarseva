<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.*" %>
<%
    String adminEmail = (String) session.getAttribute("adminEmail");
    if(adminEmail == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }

    String message = "";
    if("POST".equalsIgnoreCase(request.getMethod())) {
        String email = request.getParameter("email");
        String newPassword = request.getParameter("newpassword");

        if(email != null && !email.isEmpty()) {
            try {
                String hashedPassword = null;
                if(newPassword != null && !newPassword.isEmpty()){
                    MessageDigest md = MessageDigest.getInstance("SHA-256");
                    md.update(newPassword.getBytes());
                    byte[] digest = md.digest();
                    StringBuilder sb = new StringBuilder();
                    for(byte b : digest) sb.append(String.format("%02x", b));
                    hashedPassword = sb.toString();
                }

                Class.forName("com.mysql.cj.jdbc.Driver");
                Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/nagarseva","root","root"
                );

                PreparedStatement ps;
                if(hashedPassword != null) {
                    ps = con.prepareStatement(
                        "UPDATE admin SET email=?, password=? WHERE email=?"
                    );
                    ps.setString(1, email);
                    ps.setString(2, hashedPassword);
                    ps.setString(3, adminEmail);
                } else {
                    ps = con.prepareStatement(
                        "UPDATE admin SET email=? WHERE email=?"
                    );
                    ps.setString(1, email);
                    ps.setString(2, adminEmail);
                }

                int rows = ps.executeUpdate();
                if(rows > 0){
                    message = "✅ Profile updated successfully!";
                    session.setAttribute("adminEmail", email);
                    adminEmail = email;
                } else {
                    message = "❌ Failed to update profile.";
                }
                con.close();
            } catch(Exception e) {
                message = "❌ Error: " + e.getMessage();
            }
        } else {
            message = "❌ Email cannot be empty.";
        }
    }

    String adminName = "";
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection con = DriverManager.getConnection(
            "jdbc:mysql://localhost:3306/nagarseva","root","root"
        );
        PreparedStatement ps = con.prepareStatement(
            "SELECT username, email FROM admin WHERE email=?"
        );
        ps.setString(1, adminEmail);
        ResultSet rs = ps.executeQuery();
        if(rs.next()){
            adminName = rs.getString("username");
            adminEmail = rs.getString("email");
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
<title>Admin Profile - Nagarseva</title>
<link rel="stylesheet" href="css/addComplaint.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body{
  margin:0; 
  font-family:Arial, sans-serif;
  background:url('images/city.png') no-repeat center center fixed;
  background-size:cover;
}

/* Layout */
.dashboard-wrapper{
  display:flex;
  flex-wrap:wrap;
  min-height:100vh;
}
.sidebar{
  width:240px;
  background:black;
  padding:20px;
}
.sidebar-logo{
  font-size:26px;
  color:#ffdd57;
  text-align:center;
  margin-bottom:25px;
}
.sidebar-menu{
  list-style:none;
  padding:0;
  margin:0;
}
.sidebar-menu li{ margin-bottom:15px; }
.sidebar-menu li a{
  color:#fff;
  text-decoration:none;
  display:block;
  padding:10px 15px;
  border-radius:6px;
}
.sidebar-menu li a.active{ background:#ffdd57; color:#000; }

.dashboard-content{
  flex:1;
  padding:30px;
}

/* Form */
.form-card{
  background:rgba(0,0,0,0.8);
  padding:20px;
  border-radius:12px;
  max-width:400px;
  margin:0 auto;
  color:#fff;
}
.form-card h2{ color:#ffdd57; margin-bottom:15px; }
.email, .password{
  padding:12px;
  border-radius:8px;
  border:1px solid #ffdd57;
  outline:none;
  width:100%;
  box-sizing:border-box;
  margin-bottom:10px;
}
.btn{
  width:100%;
  padding:12px;
  background:#ffdd57;
  border:none;
  border-radius:6px;
  cursor:pointer;
  color:#000;
  font-weight:bold;
}
.btn:hover{ background:#ffc107; }

/* ✅ Responsive */
@media(max-width:768px){
  .dashboard-wrapper{ flex-direction:column; }
  .sidebar{ width:100%; text-align:center; }
  .dashboard-content{ padding:20px; }
}
@media(max-width:480px){
  .form-card{ width:90%; padding:15px; }
  .sidebar-menu li a{ padding:8px; font-size:15px; }
}
@media(max-width:320px){
.sidebar{
  width:87%;
  background:black;
  padding:20px;
}
  .form-card{ width:95%; padding:12px; }
  .btn{ padding:10px; font-size:14px; }
  .email,.password{ font-size:14px; padding:10px; }
}
</style>
</head>
<body>

<div class="dashboard-wrapper">

  <!-- Sidebar -->
  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Admin</h2>
    <ul class="sidebar-menu">
      <li><a href="adminViewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a href="manageUsers.jsp"><i class="fa-solid fa-users"></i> Manage Users</a></li>
      <li><a href="addAdmin.jsp"><i class="fa-solid fa-user-plus"></i> Add Admin</a></li>
      <li><a class="active" href="adminProfile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <!-- Main Content -->
  <main class="dashboard-content">
    <div class="form-card">
      <h2>Admin Profile</h2>
      <% if(!message.isEmpty()) { %>
          <p><%= message %></p>
      <% } %>
      <form method="post">
        <label>Full Name</label>
        <input type="text" name="username" value="<%= adminName %>" readonly>

        <label>Email</label>
        <input class="email" type="email" name="email" value="<%= adminEmail %>" required>

        <label>Current Password</label>
        <input class="password" type="password" name="password" placeholder="Enter current password" required>

        <label>New Password</label>
        <input class="password" type="password" name="newpassword" placeholder="Enter new password">

        <button type="submit" class="btn">Update Profile</button>
      </form>
    </div>
  </main>

</div>

</body>
</html>
