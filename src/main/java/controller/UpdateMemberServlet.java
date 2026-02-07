package controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/UpdateMemberServlet")
public class UpdateMemberServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String id = request.getParameter("userId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String role = request.getParameter("role");

        try {
            Class.forName("org.postgresql.Driver");
            String url = "jdbc:postgresql://localhost:5432/jspg?user=postgres&password=152007";

            try (Connection conn = DriverManager.getConnection(url)) {

                PreparedStatement pst = conn.prepareStatement(
                    "UPDATE users SET name=?, email=?, password=?, role=? WHERE user_id=?"
                );

                pst.setString(1, name);
                pst.setString(2, email);
                pst.setString(3, password);
                pst.setString(4, role);
                pst.setInt(5, Integer.parseInt(id));

                pst.executeUpdate();
            }

            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?msg=updated&id=" + id);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("assesment-ca1/admin/memberManager.jsp?err=db");
        }
    }
}

