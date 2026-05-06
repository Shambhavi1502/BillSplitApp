package com.project;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.annotation.WebServlet;

@WebServlet("/BillServlet")
public class BillServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {

	    try {
	        double bill = Double.parseDouble(request.getParameter("bill"));
	        int people = Integer.parseInt(request.getParameter("people"));

	        if (people == 0) {
	            request.setAttribute("result", "People cannot be zero!");
	            request.getRequestDispatcher("result.jsp").forward(request, response);
	            return;
	        }

	        double result = Math.round((bill / people) * 100.0) / 100.0;

	        // DB insert
	        Connection con = DBConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(
	            "INSERT INTO records(bill, people, result) VALUES (?, ?, ?)"
	        );

	        ps.setDouble(1, bill);
	        ps.setInt(2, people);
	        ps.setDouble(3, result);

	        ps.executeUpdate();

	        ps.close();
	        con.close();

	        // Forward to JSP
	        request.setAttribute("result", result);
	        request.getRequestDispatcher("result.jsp").forward(request, response);

	    } catch (Exception e) {
	        e.printStackTrace();
	        request.setAttribute("result", "Error occurred!");
	        request.getRequestDispatcher("result.jsp").forward(request, response);
	    }
	}
}