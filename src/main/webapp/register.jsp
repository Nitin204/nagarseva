<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.MessageDigest" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register - Nagarseva</title>
<link rel="stylesheet" href="css/register.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>

<header class="site-header">
    <h1>Register - Citizen</h1>
</header>

<main class="container">
  <div class="card">
    <form method="post" action="register.jsp">
      <p>
        <label>Full Name:</label><br>
        <input type="text" name="fullname" required>
      </p>
      <p>
        <label>Email:</label><br>
        <input type="email" name="email" required>
      </p>
      <p>
        <label>Phone:</label><br>
        <input type="text" name="phone" required>
      </p>
      <p>
        <label>Password:</label><br>
        <input type="password" name="password" required>
      </p>
      <p>
        <button type="submit" class="btn">Register</button>
      </p>
    </form>

    <p><a href="login.jsp" class="btn">Already Registered? Login</a></p>

    <%
      // Handle form submission
      String fullname = request.getParameter("fullname");
      String email = request.getParameter("email");
      String phone = request.getParameter("phone");
      String password = request.getParameter("password");

      if(fullname != null && email != null && phone != null && password != null) {
          try {
              // Hash password using SHA-256
              MessageDigest md = MessageDigest.getInstance("SHA-256");
              byte[] hash = md.digest(password.getBytes("UTF-8"));
              StringBuilder sb = new StringBuilder();
              for(byte b : hash) sb.append(String.format("%02x", b));
              String hashedPassword = sb.toString();

              Class.forName("com.mysql.cj.jdbc.Driver");
              Connection con = DriverManager.getConnection(
                  "jdbc:mysql://localhost:3306/nagarseva","root","root"
              );
              PreparedStatement ps = con.prepareStatement(
                  "INSERT INTO users(fullname, email, phone, password) VALUES(?,?,?,?)"
              );
              ps.setString(1, fullname);
              ps.setString(2, email);
              ps.setString(3, phone);
              ps.setString(4, hashedPassword);

              int i = ps.executeUpdate();
              if(i > 0){
                  out.println("<p style='color:lime;'>Registration Successful! <a href='login.jsp'>Login Here</a></p>");
              } else {
                  out.println("<p style='color:red;'>Registration Failed!</p>");
              }
              con.close();
          } catch(Exception e){
              out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
          }
      }
    %>

  </div>
</main>

</body>
</html>
