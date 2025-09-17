package com.nagarseva;

import java.io.*;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/submitComplaint")
@MultipartConfig(maxFileSize = 1024 * 1024 * 5) // 5MB max
public class SubmitComplaintServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:mysql://localhost:3306/nagarseva";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "root";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Check user session
        Integer userId = (Integer) request.getSession().getAttribute("id");
        if(userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String latitude = request.getParameter("latitude");
        String longitude = request.getParameter("longitude");
        Part photoPart = request.getPart("photo");

        // ✅ Validate form fields
        if(title == null || title.trim().isEmpty() ||
           description == null || description.trim().isEmpty() ||
           latitude == null || longitude == null ||
           photoPart == null || photoPart.getSize() == 0) {
            response.sendRedirect("addComplaint.jsp?status=error");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                String sql = "INSERT INTO complaints(user_id, title, description, photo, latitude, longitude, status) VALUES (?,?,?,?,?,?,?)";
                try (PreparedStatement pst = conn.prepareStatement(sql)) {
                    pst.setInt(1, userId);
                    pst.setString(2, title);
                    pst.setString(3, description);
                    pst.setBlob(4, photoPart.getInputStream());
                    pst.setString(5, latitude);
                    pst.setString(6, longitude);
                    pst.setString(7, "Pending");

                    int row = pst.executeUpdate();
                    if(row > 0) {
                        response.sendRedirect("addComplaint.jsp?status=success");
                    } else {
                        response.sendRedirect("addComplaint.jsp?status=error");
                    }
                }
            }
        } catch(Exception e) {
            e.printStackTrace();
            response.sendRedirect("addComplaint.jsp?status=error");
        }
    }
}
