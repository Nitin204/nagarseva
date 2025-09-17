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
<title>Track Status - Nagarseva</title>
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
.complaint-card img {
    width: 100px;
    height: 100px;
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
.details p{
color:black;
font-size: 18px;
}
.title{
color:black;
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
</style>
</head>
<body>

<div class="dashboard-wrapper">
  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Nagarseva</h2>
    <ul class="sidebar-menu">
      <li><a href="addComplaint.jsp"><i class="fa-solid fa-plus"></i> New Complaint</a></li>
      <li><a href="viewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a class="active" href="trackStatus.jsp"><i class="fa-solid fa-spinner"></i> Track Status</a></li>
      <li><a href="profile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <main class="dashboard-content">
    <header class="site-header">
      <h1>Track Complaint Status</h1>
      <p class="tagline">Check the status of your complaints</p>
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
                String status = rs.getString("status");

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
            <div class="title"><%= title %></div>
            <p><strong>Status:</strong> <span class="status status-<%= status.replaceAll("\\s+","") %>"><%= status %></span></p>
          </div>
        </div>
      <%
            }
            if(!hasComplaints){
                out.println("<h3 style='white;'>No complaints to track yet.</h3>");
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
