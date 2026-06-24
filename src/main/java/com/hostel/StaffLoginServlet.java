package com.hostel;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/StaffLoginServlet")
public class StaffLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        String staff_name =
        request.getParameter("staff_name");

        String phone =
        request.getParameter("phone");

        try{

            Connection con =
            DBConnection.getConnection();

            String query =
            "SELECT * FROM maintenance_staff WHERE staff_name=? AND phone=?";

            PreparedStatement ps =
            con.prepareStatement(query);

            ps.setString(1, staff_name);
            ps.setString(2, phone);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){

                response.sendRedirect("staffDashboard.jsp");

            }else{

                response.getWriter().println("Invalid Login");
            }

        }catch(Exception e){

            e.printStackTrace();
        }
    }
}