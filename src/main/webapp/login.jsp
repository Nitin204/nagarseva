<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.security.*" %>
<%
    String loginError = "";

    String email = request.getParameter("email");
    String password = request.getParameter("password");

    if(email != null && password != null) {
        try {
            // Hash the entered password
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            md.update(password.getBytes());
            byte[] digest = md.digest();
            StringBuilder sb = new StringBuilder();
            for(byte b : digest) sb.append(String.format("%02x", b));
            String hashedPassword = sb.toString();

            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/nagarseva","root","root"
            );

            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM users WHERE email=? AND password=?"
            );
            ps.setString(1, email);
            ps.setString(2, hashedPassword);

            ResultSet rs = ps.executeQuery();
            if(rs.next()){
                // ✅ Set session attributes
                session.setAttribute("id", rs.getInt("id"));
                session.setAttribute("fullname", rs.getString("fullname"));
                session.setAttribute("email", rs.getString("email"));

                // ✅ Redirect to user dashboard
                response.sendRedirect("addComplaint.jsp");
                return;
            } else {
                loginError = "❌ Invalid Email or Password!";
            }
            con.close();
        } catch(Exception e){
            loginError = "❌ Error: " + e.getMessage();
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Nagarseva</title>
<link rel="stylesheet" href="css/login.css">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
</head>
<body>

<header class="site-header">
    <h1>Citizen Login</h1>
    <p class="tagline">Access your complaint portal</p>
</header>

<main class="container">
  <div class="card">
    <form method="post">
      <p>
        <label>Email:</label><br>
        <input type="email" name="email" required>
      </p>
      <p>
        <label>Password:</label><br>
        <input type="password" name="password" required>
      </p>
      <p>
        <button type="submit" class="btn">Login</button>
      </p>
    </form>

    <p><a href="register.jsp" class="btn">New User? Register</a></p>

    <% if(!loginError.isEmpty()) { %>
        <p style="color:red;"><%= loginError %></p>
    <% } %>
  </div>
</main>

<footer class="footer">
  Built for demo — Tomcat 9, MySQL
</footer>

</body>
</html>
