<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!doctype html>
<html>
<head>
  <meta charset="utf-8">
  <title>Nagarseva - Home</title>
  <link rel="stylesheet" href="css/register.css">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
  
  .card{
   margin-top:40px;
  }
  .card i{
   margin-top:50px;
   color: #ffdd57;
  }
  .tagline{
    margin-top:2px;
  }
  .site-header{
    text-align: center;
    padding: 30px 30px;
    height:60px;
    background: rgba(0, 0, 0, 0.85);
  }
  </style>
</head>
<body>
  <header class="site-header">
    <h1><i class="fa-solid fa-city"></i> Nagarseva</h1>
    <p class="tagline">Your Smart City Complaint Portal</p>
  </header>

  <main class="container">
    <!-- Citizen Card -->
    <div class="card">
      <i class="fa-solid fa-user fa-3x icon"></i>
      <h2>Citizen</h2>
      <p>
        <a href="register.jsp" class="btn">Register</a>
        <span style="display:inline-block; margin: 0 5px;">or</span>
        <a href="login.jsp" class="btn">Login</a>
      </p>
    </div>

    <!-- Admin Card -->
    <div class="card">
      <i class="fa-solid fa-user-shield fa-3x icon"></i>
      <h2>Admin</h2>
      <p>
        <a href="adminLogin.jsp" class="btn">Admin Login</a>
      </p>
    </div>
  </main>

  
</body>
</html>
