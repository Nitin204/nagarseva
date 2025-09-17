<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.io.*, java.util.Base64" %>
<%
    // Ensure admin is logged in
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
<title>Admin - View Complaints</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="css/addComplaint.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
body {
    margin:0;
    font-family: Arial, sans-serif;
    background-color: #121212;
    color: #fff;
}

/* Dashboard wrapper */
.dashboard-wrapper {
    display: flex;
    min-height: 100vh;
}

/* Sidebar */
.sidebar {
    width: 220px;
    background-color: black;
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
.sidebar-menu li { margin-bottom: 15px; }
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
.site-header h1 {
    margin:0;
    font-size: 28px;
    color: #ffdd57;
}
.site-header p {
    color:#bbb;
    margin-top:5px;
    font-size:16px;
}

/* Complaints grid */
.cards-grid {
    display: grid;
    grid-template-columns: repeat(auto-fill,minmax(280px,1fr));
    gap:20px;
    margin-top:20px;
}

/* Complaint card */
.complaint-card {
    background: rgba(0,0,0,0.85);
    border-radius:12px;
    padding:15px;
    display:flex;
    flex-direction:column;
    gap:10px;
    box-shadow:0 4px 12px rgba(0,0,0,0.3);
}
.complaint-card img {
    width:100%;
    height:200px;
    object-fit:cover;
    border-radius:8px;
    border:2px solid #ffdd57;
}
.complaint-card h3 { font-size:18px; margin:5px 0; }
.status-badge {
    padding:5px 10px;
    border-radius:20px;
    font-weight:bold;
    color:#fff;
    display:inline-block;
}
.status-Pending { background-color:#ff9800; }
.status-InProgress { background-color:#2196f3; }
.status-Resolved { background-color:#4caf50; }

.status-form select {
    padding:6px;
    border-radius:6px;
    border:1px solid #ffdd57;
    margin-top:5px;
    width:100%;
    background:#2a2a2a;
    color:#fff;
}
.status-form button {
    padding:6px 12px;
    margin-top:5px;
    background-color:#ffdd57;
    border:none;
    border-radius:6px;
    cursor:pointer;
    width:100%;
}
.status-form button:hover { background-color:#ffc107; }

.map-btn {
    display:inline-block;
    margin-top:5px;
    padding:6px 12px;
    background:#3498db;
    color:#fff;
    border-radius:6px;
    text-decoration:none;
    font-size:14px;
    text-align:center;
}

/* Responsive */
@media (max-width:1024px){ .dashboard-wrapper{ flex-direction:column; } .sidebar{ width:100%; padding:15px; } }
@media (max-width:768px){ .cards-grid{ grid-template-columns:1fr 1fr; } .complaint-card img{ height:160px; } }
@media (max-width:480px){ .cards-grid{ grid-template-columns:1fr; } .status-form select,.status-form button{ width:100%; } }
@media (max-width:360px){ .site-header h1{ font-size:20px; } .site-header p{ font-size:12px; } .complaint-card img{ height:140px; } }
@media (max-width:320px){ .dashboard-content{ padding:15px; } .complaint-card{ padding:10px; } .status-form select,.status-form button{ font-size:13px; padding:5px; } }
</style>
</head>
<body>

<div class="dashboard-wrapper">
  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Admin</h2>
    <ul class="sidebar-menu">
      <li><a class="active" href="adminViewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a href="manageUsers.jsp"><i class="fa-solid fa-users"></i> Manage Users</a></li>
      <li><a href="addAdmin.jsp"><i class="fa-solid fa-user-plus"></i> Add Admin</a></li>
      <li><a href="adminProfile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <main class="dashboard-content">
    <header class="site-header">
      <h1>All Complaints</h1>
      <p class="tagline">Manage and update user complaints</p>
    </header>

    <div class="cards-grid">
      <%
        try{
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nagarseva","root","root");
            PreparedStatement ps = con.prepareStatement("SELECT * FROM complaints ORDER BY created_at DESC");
            ResultSet rs = ps.executeQuery();
            boolean hasComplaints=false;
            while(rs.next()){
                hasComplaints=true;
                int id = rs.getInt("id");
                String title = rs.getString("title");
                String description = rs.getString("description");
                String latitude = rs.getString("latitude");
                String longitude = rs.getString("longitude");
                String status = rs.getString("status");
                Timestamp createdAt = rs.getTimestamp("created_at");
                Blob photoBlob = rs.getBlob("photo");
                String base64Photo="";
                if(photoBlob!=null){
                    InputStream in=photoBlob.getBinaryStream();
                    ByteArrayOutputStream outStream=new ByteArrayOutputStream();
                    byte[] buffer=new byte[4096]; int bytesRead;
                    while((bytesRead=in.read(buffer))!=-1) outStream.write(buffer,0,bytesRead);
                    base64Photo=Base64.getEncoder().encodeToString(outStream.toByteArray());
                }
      %>
      <div class="complaint-card">
        <% if(!base64Photo.isEmpty()){ %>
            <img src="data:image/jpeg;base64,<%= base64Photo %>" alt="Complaint Photo">
        <% } %>
        <h3><%= title %></h3>
        <p><strong>Description:</strong> <%= description %></p>
        <p><strong>Submitted At:</strong> <%= createdAt %></p>
        <span class="status-badge status-<%= status.replaceAll("\\s+","") %>"><%= status %></span>

        <form action="updateStatus.jsp" method="post" class="status-form">
          <input type="hidden" name="id" value="<%= id %>">
          <select name="status">
            <option value="Pending" <%= "Pending".equals(status)?"selected":"" %>>Pending</option>
            <option value="In Progress" <%= "In Progress".equals(status)?"selected":"" %>>In Progress</option>
            <option value="Resolved" <%= "Resolved".equals(status)?"selected":"" %>>Resolved</option>
          </select>
          <button type="submit">Update</button>
        </form>

        <a class="map-btn" target="_blank" href="https://www.google.com/maps?q=<%= latitude %>,<%= longitude %>">📍 View on Map</a>
      </div>
      <%
            }
            if(!hasComplaints){
                out.println("<h3 style='color:white;'>No complaints submitted yet.</h3>");
            }
            rs.close(); ps.close(); con.close();
        }catch(Exception e){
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