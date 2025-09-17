<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.io.*, java.util.Base64" %>
<%
    Integer userId = (Integer) session.getAttribute("id");
    if(userId == null){
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Complaints - Nagarseva</title>
<link rel="stylesheet" href="css/addComplaint.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
<style>
.complaint-card {
    display: flex;
    gap: 15px;
    padding: 15px;
    margin-bottom: 15px;
    background: white;
    border-radius: 10px;
    align-items: flex-start;
    flex-wrap: wrap;
}
.details p{
color:black;
font-size: 18px;
}
.title{
color:black;
}
.complaint-card img {
    width: 260px;
    height: 260px;
    object-fit: cover;
    border-radius: 8px;
}
.complaint-card .details {
    flex: 1;
    color: #fff;
}
.complaint-card .details .title {
    font-weight: bold;
    font-size: 18px;
    margin-bottom: 5px;
}
.status {
    font-weight: bold;
    padding: 2px 6px;
    border-radius: 5px;
    color: #fff;
}
.status-Pending { background-color: #ff9800; }
.status-InProgress { background-color: #2196f3; }
.status-Resolved { background-color: #4caf50; }
.location-btn {
    margin-top: 5px;
    padding: 4px 8px;
    background: #4caf50;
    color: #fff;
    border: none;
    border-radius: 5px;
    height:40px;
    width:200px;
    cursor: pointer;
}
.location-btn:hover { background: #45a049; }
</style>
</head>
<body>

<div class="dashboard-wrapper">
  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Nagarseva</h2>
    <ul class="sidebar-menu">
      <li><a href="addComplaint.jsp"><i class="fa-solid fa-plus"></i> New Complaint</a></li>
      <li><a class="active" href="viewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a href="trackStatus.jsp"><i class="fa-solid fa-spinner"></i> Track Status</a></li>
      <li><a href="profile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <main class="dashboard-content">
    <header class="site-header">
      <h1>Your Complaints</h1>
      <p class="tagline">All complaints you have submitted</p>
    </header>

    <div class="complaints-wrapper">
      <%
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/nagarseva","root","root");
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM complaints WHERE user_id=? ORDER BY created_at DESC"
            );
            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            boolean hasComplaints = false;
            while(rs.next()) {
                hasComplaints = true;
                String title = rs.getString("title");
                String description = rs.getString("description");
                String latitude = rs.getString("latitude");
                String longitude = rs.getString("longitude");
                String status = rs.getString("status");
                Timestamp createdAt = rs.getTimestamp("created_at");

                Blob photoBlob = rs.getBlob("photo");
                String base64Photo = "";
                if(photoBlob != null){
                    InputStream in = photoBlob.getBinaryStream();
                    ByteArrayOutputStream outStream = new ByteArrayOutputStream();
                    byte[] buffer = new byte[4096];
                    int bytesRead;
                    while((bytesRead = in.read(buffer)) != -1){
                        outStream.write(buffer, 0, bytesRead);
                    }
                    base64Photo = Base64.getEncoder().encodeToString(outStream.toByteArray());
                }
      %>
        <div class="complaint-card">
          <% if(!base64Photo.isEmpty()){ %>
              <img src="data:image/jpeg;base64,<%= base64Photo %>" alt="Photo">
          <% } %>
          <div class="details">
            <div class="title"><h3><%= title %></h3></div>
            <p><strong>Description:</strong> <%= description %></p>
            <p><strong>Location:</strong> Lat: <%= latitude %>, Long: <%= longitude %></p>
            <p><strong>Status:</strong> <span class="status status-<%= status.replaceAll("\\s+","") %>"><%= status %></span></p>
            <p><strong>Submitted At:</strong> <%= createdAt %></p>
             <button class="location-btn" onclick="window.open('https://www.google.com/maps?q=<%= latitude %>,<%= longitude %>','_blank')">Show Location</button>
          </div>
        </div>
      <%
            }
            if(!hasComplaints){
                out.println("<h3 style='color:white;'>You have not submitted any complaints yet.</h3>");
            }
            con.close();
        } catch(Exception e){
            out.println("<p style='color:red;'>Error: "+e.getMessage()+"</p>");
        }
      %>
    </div>
  </main>
</div>

</body>
</html>
