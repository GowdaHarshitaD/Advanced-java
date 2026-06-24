package com.hostel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UpdateStatusServlet")
public class UpdateStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

    	int complaint_id =
    			Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");

        try{

            Connection con = DBConnection.getConnection();

            String query =
            "UPDATE complaints SET status=? WHERE complaint_id=?";

            PreparedStatement ps =
            con.prepareStatement(query);

            ps.setString(1,status);
            ps.setInt(2,complaint_id);

            ps.executeUpdate();

            response.sendRedirect("adminDashboard.jsp");

        }catch(Exception e){

            e.printStackTrace();
        }
    }
}