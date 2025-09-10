package hospitalmanagement;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
@WebServlet("/Register")
public class Register extends HttpServlet {

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		HttpSession session=request.getSession();

		String fname=(String)request.getParameter("first");
		String lname=(String)request.getParameter("last");
		String gender=(String)request.getParameter("gender");
		String dob=(String)request.getParameter("dob");
		String mobile=(String)request.getParameter("mobile");
		String password1=(String)request.getParameter("password");
		String password2=(String)request.getParameter("confirm-password");

		String url="jdbc:mysql://localhost:3306/hospitalmanagement";
		String username="root";
		String password="Raju986&";
		String query="insert into patients_data(first_name,last_name,gender,dob,number,pass) values(?,?,?,?,?,?)";
		String query1="select number from patients_data where number=?";
		String query2="select first_name from patients_data where number=?";
		String query3="select id from patients_data where number=?";

		RequestDispatcher dispatcher=null;
		PrintWriter out=response.getWriter();
		try{
			Class.forName("com.mysql.jdbc.Driver");
		Connection con=DriverManager.getConnection(url,username,password);
		PreparedStatement pst=con.prepareStatement(query);
		PreparedStatement pst1=con.prepareStatement(query1);
		PreparedStatement pst2=con.prepareStatement(query2);
		PreparedStatement pst3=con.prepareStatement(query3);



		pst1.setString(1, mobile);
		pst.setString(1,fname);
		pst.setString(2,lname);
		pst.setString(3,gender);
		pst.setString(4,dob);
		pst.setString(5,mobile);
		pst.setString(6,password1);
		pst2.setString(1, mobile);
		pst3.setString(1, mobile);
		if(password1.equals(password2))
		{
			ResultSet rs=pst1.executeQuery();
			if(rs.next())
			{
				request.setAttribute("status","failed");

				dispatcher=request.getRequestDispatcher("Register.jsp");
			}
			else
			{
				int Count=pst.executeUpdate();
				if(Count>0)
				{
					ResultSet rs2=pst2.executeQuery();
					ResultSet rs3=pst3.executeQuery();
					rs2.next();
					rs3.next();
					String uname=rs2.getString(1);
					String uid=rs3.getString(1);
					if(uname!=null && uid!=null)
					{
						session.setAttribute("username",uname);
						session.setAttribute("uid",uid);
					}

					response.sendRedirect("Appointment.jsp");

				}
				else {
					request.setAttribute("status","failed");
					dispatcher=request.getRequestDispatcher("Register.jsp");


				}
			}



		}else
		{
			request.setAttribute("status","wrong");

			dispatcher=request.getRequestDispatcher("Register.jsp");


		}
		dispatcher.forward(request,response);

		con.close();
		}
	

		catch(Exception e1)
		{
out.print(e1);
		}






			
	}

}
