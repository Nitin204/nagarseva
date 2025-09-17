<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%
    // ✅ Ensure user is logged in
    Integer userId = (Integer) session.getAttribute("id");
    if(userId == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>New Complaint - Nagarseva</title>
<link rel="stylesheet" href="css/addComplaint.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body>

<div class="dashboard-wrapper">

  <!-- Sidebar -->
  <aside class="sidebar">
    <h2 class="sidebar-logo"><i class="fa-solid fa-city"></i> Nagarseva</h2>
    <ul class="sidebar-menu">
      <li><a class="active" href="addComplaint.jsp"><i class="fa-solid fa-plus"></i> New Complaint</a></li>
      <li><a href="viewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a href="trackStatus.jsp"><i class="fa-solid fa-spinner"></i> Track Status</a></li>
      <li><a href="profile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <!-- Main content -->
  <main class="dashboard-content">
    <header class="site-header">
      <h1>New Complaint</h1>
      <p class="tagline">Raise your issue with photo and location</p>
    </header>

    <div class="form-card">
      <!-- ✅ Submit to Servlet -->
      <form action="submitComplaint" method="post" enctype="multipart/form-data">
        <label>Title</label>
        <input type="text" name="title" required>

        <label>Description</label>
        <textarea name="description" rows="4" required></textarea>

        <label>Upload Photo</label>
        <input type="file" name="photo" accept="image/*" required>

        <label>Location</label>
        <input type="text" id="latitude" name="latitude" placeholder="Latitude" readonly required>
        <input type="text" id="longitude" name="longitude" placeholder="Longitude" readonly required>
        <button type="button" class="btn small" onclick="getLocation()">📍 Get Location</button>

        <button type="submit" class="btn">Submit Complaint</button>
      </form>
    </div>
  </main>
</div>

<script>
function getLocation() {
  if (navigator.geolocation) {
    navigator.geolocation.getCurrentPosition(showPosition, showError);
  } else {
    alert("Geolocation is not supported by this browser.");
  }
}

function showPosition(position) {
  document.getElementById("latitude").value = position.coords.latitude;
  document.getElementById("longitude").value = position.coords.longitude;
}

function showError(error) {
  alert("Error getting location. Please allow location access.");
}

// ✅ Show popup based on query param
const params = new URLSearchParams(window.location.search);
const status = params.get('status');
if(status === 'success') alert('✅ Complaint submitted successfully!');
if(status === 'error') alert('❌ Error submitting complaint. Please try again.');
</script>

</body>
</html>
