<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String adminEmail = (String) session.getAttribute("adminEmail");
    if(adminEmail == null){
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Admin - Nagarseva</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="css/addComplaint.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
* { box-sizing: border-box; }

body {
    margin:0;
    font-family: Arial, sans-serif;
    color:#fff;
}

/* Dashboard wrapper */
.dashboard-wrapper {
    display:flex;
    min-height:100vh;
}

/* Sidebar */
.sidebar {
    width:220px;
    background-color:black;
    padding:20px;
    flex-shrink:0;
}
.sidebar-logo { font-size:28px; font-weight:bold; margin-bottom:30px; color:#ffdd57; text-align:center; }
.sidebar-menu { list-style:none; padding:0; }
.sidebar-menu li { margin-bottom:15px; }
.sidebar-menu li a {
    color:#fff; text-decoration:none; display:block; padding:10px 15px; border-radius:6px; transition:0.2s;
}
.sidebar-menu li a:hover, .sidebar-menu li a.active { background-color:#ffdd57; color:#000; }

/* Main content */
.dashboard-content { flex:1; padding:30px; }
.site-header h1 { margin:0; font-size:28px; color:#ffdd57; }
.site-header p { color:#bbb; margin-top:5px; font-size:16px; }

/* Form card */
.form-card {
    background:#1a1a1a;
    padding:25px;
    border-radius:12px;
    
    box-shadow:0 4px 12px rgba(0,0,0,0.5);
    max-width:500px;
    width:100%;
    margin:10 auto;
}
.form-card h2 { margin-top:0; margin-bottom:20px; color:#ffdd57; }
.form-card label { display:block; margin:10px 0 5px; font-weight:bold; }
.form-card input {
    width:100%; padding:10px; border-radius:6px; border:1px solid #444;
    background-color:#2a2a2a; color:#fff; font-size:16px;
}
.form-card button {
    margin-top:15px; padding:12px 18px;
    background-color:#2196f3; color:#fff; border:none; border-radius:6px;
    cursor:pointer; font-size:16px;
}
.form-card button:hover { background-color:#0b7dda; }

/* Responsive adjustments */
@media (max-width:1024px){ .dashboard-wrapper{ flex-direction:column; } .sidebar{ width:100%; padding:15px; } }
@media (max-width:768px){ .form-card{ max-width:400px; padding:20px; } .site-header h1{ font-size:24px; } .site-header p{ font-size:14px; } .form-card input,.form-card button{ font-size:15px; } }
@media (max-width:480px){ .form-card{ width:95%; padding:15px; } .site-header h1{ font-size:20px; } .site-header p{ font-size:13px; } .form-card input,.form-card button{ font-size:14px; padding:10px; } }
@media (max-width:360px){ .form-card input,.form-card button{ font-size:13px; padding:8px; } }
@media (max-width:320px){
    .dashboard-content{ padding:10px; }
    .form-card{ padding:10px; border-radius:10px; }
    .site-header h1{ font-size:18px; }
    .site-header p{ font-size:12px; }
    .form-card input,.form-card button{ font-size:12px; padding:8px; }
}
</style>
</head>
<body>

<div class="dashboard-wrapper">

  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Admin</h2>
    <ul class="sidebar-menu">
      <li><a href="adminViewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a href="manageUsers.jsp"><i class="fa-solid fa-users"></i> Manage Users</a></li>
      <li><a class="active" href="addAdmin.jsp"><i class="fa-solid fa-user-plus"></i> Add Admin</a></li>
      <li><a href="adminProfile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <main class="dashboard-content">
    <header class="site-header">
      <h1>Add New Admin</h1>
      <p>Fill the form below to add a new admin account</p>
    </header>

    <div class="form-card">
      <h2>Admin Details</h2>
      <form action="saveAdmin.jsp" method="post">
        <label for="username">Username</label>
        <input type="text" id="username" name="username" placeholder="Enter username" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" placeholder="Enter email" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" placeholder="Enter password" required>

        <button type="submit">Add Admin</button>
      </form>
    </div>
  </main>
</div>

<script>
const params = new URLSearchParams(window.location.search);
if(params.get('success')==='true') alert('✅ Admin added successfully!');
if(params.get('error')==='empty') alert('❌ Please fill all fields.');
if(params.get('error')==='exists') alert('❌ Email already exists.');
if(params.get('error')==='false') alert('❌ Failed to add admin.');
if(params.get('error')==='exception') alert('❌ An unexpected error occurred.');
</script>

</body>
</html>
