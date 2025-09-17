<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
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
      <li><a href="userDashboard.jsp"><i class="fa-solid fa-home"></i> Dashboard</a></li>
      <li><a class="active" href="addComplaint.jsp"><i class="fa-solid fa-plus"></i> New Complaint</a></li>
      <li><a href="viewComplaints.jsp"><i class="fa-solid fa-list"></i> View Complaints</a></li>
      <li><a href="trackStatus.jsp"><i class="fa-solid fa-spinner"></i> Track Status</a></li>
      <li><a href="profile.jsp"><i class="fa-solid fa-user"></i> Profile</a></li>
      <li><a href="logout.jsp"><i class="fa-solid fa-right-from-bracket"></i> Logout</a></li>
    </ul>
  </aside>

  <!-- Main content -->
  <main class="dashboard-content">
    <header class="site-header">
      <h1>New Complaint</h1>
      <p class="tagline">Raise your issue with photo and location</p>
    </header>

    <div class="form-card">
      <form id="complaintForm" enctype="multipart/form-data">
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
// Get geolocation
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
  switch(error.code) {
    case error.PERMISSION_DENIED: alert("User denied the request for Geolocation."); break;
    case error.POSITION_UNAVAILABLE: alert("Location information is unavailable."); break;
    case error.TIMEOUT: alert("The request to get user location timed out."); break;
    default: alert("An unknown error occurred."); break;
  }
}

// AJAX form submission
document.getElementById("complaintForm").addEventListener("submit", function(e){
  e.preventDefault(); // prevent page reload

  const form = e.target;
  const formData = new FormData(form);

  const xhr = new XMLHttpRequest();
  xhr.open("POST", "submitComplaint", true);

  xhr.onload = function() {
    if(xhr.status === 200){
      if(xhr.responseText.trim() === "success"){
        alert("✅ Complaint submitted successfully!");
        form.reset();
      } else {
        alert("❌ Error submitting complaint. Please check all fields and try again.");
      }
    } else {
      alert("❌ Server error! Status: " + xhr.status);
    }
  };

  xhr.onerror = function() {
    alert("❌ Network error. Please try again.");
  };

  xhr.send(formData);
});
</script>

</body>
</html>
