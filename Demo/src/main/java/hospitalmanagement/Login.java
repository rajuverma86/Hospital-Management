package hospitalmanagement;
import java.sql.*;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/Login")
public class Login extends HttpServlet {
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		PrintWriter out=response.getWriter();
		HttpSession session=request.getSession();
		String uname=(String)request.getParameter("Name");
		session.setAttribute("mobile", uname);

		String pass=(String)request.getParameter("password");
		String url="jdbc:mysql://localhost:3306/hospitalmanagement";
		String username="root";
		String password="Raju986&";
		String query1="select number from patients_data where number=?";
		String query2="select pass from patients_data where number=?";
		String query3="select id from patients_data where number=?";
		String query4="select first_name from patients_data where number=?";

RequestDispatcher dispatcher=null;
		try{
		Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection(url,username,password);

		PreparedStatement pst1=con.prepareStatement(query1);
		PreparedStatement pst2=con.prepareStatement(query2);
		PreparedStatement pst3=con.prepareStatement(query3);
		PreparedStatement pst4=con.prepareStatement(query4);


		pst1.setString(1,uname);
		pst2.setString(1,uname);
		pst3.setString(1, uname);
		pst4.setString(1, uname);


		ResultSet rs1=pst1.executeQuery();
		ResultSet rs2=pst2.executeQuery();
		ResultSet rs3=pst3.executeQuery();
		ResultSet rs4=pst4.executeQuery();
		if(rs1.next()&&rs2.next())
		{
		String s2=rs2.getString(1);
			if( s2.equals(pass))
			{
				rs4.next();
				String username1=rs4.getString(1);
				session.setAttribute("username", username1);
				rs3.next();
String uid=rs3.getString(1);
session.setAttribute("uid", uid);
response.sendRedirect("Appointment.jsp");}

			else{
request.setAttribute("status","failed");
dispatcher=request.getRequestDispatcher("Login.jsp");
			}
			
		}
		else
		{
			request.setAttribute("status","failed");
			dispatcher=request.getRequestDispatcher("Login.jsp");	
		}

	
		dispatcher.forward(request, response);

		con.close();
		

		}
		catch(Exception e)
		{
			out.print(e.getMessage());
		}
	}

}
