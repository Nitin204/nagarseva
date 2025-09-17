<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    String adminEmail = (String) session.getAttribute("adminEmail");
    if(adminEmail == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Manage Users - Nagarseva Admin</title>
<link rel="stylesheet" href="css/addComplaint.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
* { box-sizing: border-box; }

body {
    margin: 0;
    font-family: Arial, sans-serif;
    background-color: #121212;
    color: #fff;
}

.dashboard-wrapper {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 220px;
    background-color: black;
    color: #fff;
    padding: 20px;
    flex-shrink: 0;
}
.sidebar-logo {
    font-size: 28px;
    font-weight: bold;
    margin-bottom: 30px;
    color: #ffdd57;
    text-align: center;
}
.sidebar-menu {
    list-style: none;
    padding: 0;
}
.sidebar-menu li {
    margin-bottom: 15px;
}
.sidebar-menu li a {
    color: #fff;
    text-decoration: none;
    display: block;
    padding: 10px 15px;
    border-radius: 6px;
    transition: 0.2s;
}
.sidebar-menu li a:hover, .sidebar-menu li a.active {
    background-color: #ffdd57;
    color: #000;
}

/* Main content */
.dashboard-content {
    flex: 1;
    padding: 30px;
}
.site-header {
    margin-bottom: 30px;
}
.site-header h1 {
    margin: 0;
    font-size: 32px;
    font-weight: bold;
    color: #ffdd57;
}
.site-header p {
    color: #bbb;
    margin-top: 8px;
    font-size: 18px;
}

/* Users grid */
.users-wrapper {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
    gap: 20px;
}

/* User card */
.user-card {
    background: #1a1a1a;
    border-radius: 12px;
    padding: 20px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.5);
    display: flex;
    flex-direction: column;
    transition: transform 0.2s;
}
.user-card:hover {
    transform: translateY(-5px);
}
.user-card h3 {
    margin: 0 0 12px 0;
    font-size: 22px;
    color: #ffdd57;
    border-bottom: 1px solid #333;
    padding-bottom: 5px;
}
.user-card p {
    margin: 6px 0;
    font-size: 16px;
    color: #fff;
}
.status {
    font-weight: bold;
    padding: 4px 8px;
    border-radius: 6px;
    color: #fff;
    display: inline-block;
}
.status-Active { background-color: #4caf50; }
.status-Inactive { background-color: #f44336; }

/* Status update form */
.status-form {
    margin-top: 12px;
    display: flex;
    gap: 10px;
    flex-wrap: wrap;
}
.status-form select {
    padding: 6px;
    border-radius: 5px;
    border: 1px solid #444;
    flex: 1;
    min-width: 120px;
    background-color: #2a2a2a;
    color: #fff;
}
.status-form button {
    padding: 6px 12px;
    border: none;
    background-color: #2196f3;
    color: #fff;
    border-radius: 5px;
    cursor: pointer;
    flex-shrink: 0;
}
.status-form button:hover {
    background-color: #0b7dda;
}

/* Responsive adjustments */
@media (max-width: 1024px){
    .dashboard-wrapper { flex-direction: column; }
    .sidebar { width: 100%; padding: 15px; }
}
@media (max-width: 768px){
    .users-wrapper { grid-template-columns: repeat(auto-fill, minmax(240px, 1fr)); }
}
@media (max-width: 480px){
    .users-wrapper { grid-template-columns: 1fr; }
    .status-form { flex-direction: column; }
    .status-form select, .status-form button { width: 100%; }
}
@media (max-width: 360px){
    .dashboard-content { padding: 15px; }
    .site-header h1 { font-size: 20px; }
    .site-header p { font-size: 14px; }
    .user-card h3 { font-size: 18px; }
    .user-card p { font-size: 14px; }
    .status-form select, .status-form button { font-size: 13px; padding: 6px; }
}
@media (max-width: 320px){
    .dashboard-content { padding: 10px; }
    .site-header h1 { font-size: 18px; }
    .site-header p { font-size: 12px; }
    .user-card { padding: 12px; border-radius: 10px; }
    .user-card h3 { font-size: 16px; }
    .user-card p { font-size: 12px; }
    .status-form select, .status-form button { font-size: 12px; padding: 5px; }
}
</style>
</head>
<body>

<div class="dashboard-wrapper">

  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Admin</h2>
    <ul class="sidebar-menu">
      <li><a href="adminViewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a class="active" href="manageUsers.jsp"><i class="fa-solid fa-users"></i> Manage Users</a></li>
      <li><a href="addAdmin.jsp"><i class="fa-solid fa-user-plus"></i> Add Admin</a></li>
      <li><a href="adminProfile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <main class="dashboard-content">
    <header class="site-header">
      <h1>Manage Users</h1>
      <p>View all registered users and update their status</p>
    </header>

    <div class="users-wrapper">
      <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nagarseva","root","root");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM users ORDER BY id DESC");
            ResultSet rs = ps.executeQuery();

            boolean hasUsers = false;
            while(rs.next()){
                hasUsers = true;
                int id = rs.getInt("id");
                String name = rs.getString("fullname");
                String email = rs.getString("email");
                String phone = rs.getString("phone");
                String status = rs.getString("status");
      %>
      <div class="user-card">
        <h3><%= name %></h3>
        <p><strong>Email:</strong> <%= email %></p>
        <p><strong>Phone:</strong> <%= phone %></p>
        <p><strong>Status:</strong> <span class="status status-<%= status %>"><%= status %></span></p>

        <form class="status-form" action="updateUserStatus.jsp" method="post">
          <input type="hidden" name="id" value="<%= id %>">
          <select name="status">
            <option value="Active" <%= "Active".equals(status) ? "selected" : "" %>>Active</option>
            <option value="Inactive" <%= "Inactive".equals(status) ? "selected" : "" %>>Inactive</option>
          </select>
          <button type="submit">Update</button>
        </form>
      </div>
      <%
            }
            if(!hasUsers){
                out.println("<h3 style='color:white;'>No users found.</h3>");
            }
            rs.close();
            ps.close();
            con.close();
        } catch(Exception e){
            out.println("<p style='color:red;'>Error: "+e.getMessage()+"</p>");
        }
      %>
    </div>
  </main>
</div>

<script>
const params = new URLSearchParams(window.location.search);
if(params.get('update')==='success') alert('✅ Status updated successfully!');
if(params.get('update')==='error') alert('❌ Failed to update status.');
</script>

</body>
</html>
