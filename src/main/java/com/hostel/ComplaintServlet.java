package com.hostel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.hostel.DBConnection;

@WebServlet("/ComplaintServlet")
public class ComplaintServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String student_id = request.getParameter("student_id");
        String complaint_type = request.getParameter("complaint_type");
        String description = request.getParameter("description");

        try {

            Connection con = DBConnection.getConnection();

            String query = "INSERT INTO complaints(student_id, complaint_type, description, status) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setInt(1, Integer.parseInt(student_id));
            ps.setString(2, complaint_type);
            ps.setString(3, description);
            ps.setString(4, "Pending");

            int i = ps.executeUpdate();

            if(i > 0) {

                response.sendRedirect("dashboard.jsp");

            } else {

                response.getWriter().println("Complaint Not Added");

            }

        } catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(e);

        }
    }
}