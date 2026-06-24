package com.hostel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
@WebServlet("/UpdateComplaintServlet")
public class UpdateComplaintServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        String status = request.getParameter("status");

        try {

            Connection con = DBConnection.getConnection();

            String query = "update complaints set status=? where complaint_id=?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, status);
            ps.setInt(2, id);

            int i = ps.executeUpdate();

            if(i > 0) {
                response.sendRedirect(("viewComplaints.jsp"));
            }
        } catch(Exception e) {
            System.out.println(e);
        }
    }


}
