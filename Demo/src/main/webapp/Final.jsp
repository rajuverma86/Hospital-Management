<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<%@page
import="java.sql.*"
 %>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
 <%
 String aptDate=request.getParameter("aptDate");
 String aptTime=request.getParameter("aptTime");
 String doctor_id=session.getAttribute("did").toString();
 String patient_id=session.getAttribute("uid").toString();
 if(aptDate!=null && aptTime!=null)
 {
	 session.setAttribute("aptDate",aptDate);
	 session.setAttribute("aptTime",aptTime);
 }
 //steps of jdbc
 String query="update appointments set aptstatus=?, patient_id=? where doctor_id=? and appointment_time=? and appointment_date=?";
 String url="jdbc:mysql://localhost:3306/hospitalmanagement";
 String username="root";
 String password="Raju986&";
 try{
 Class.forName("com.mysql.jdbc.Driver");
 Connection con=DriverManager.getConnection(url,username,password);
 PreparedStatement pst=con.prepareStatement(query);
 pst.setString(1,"Booked");
 pst.setString(2,patient_id);
 pst.setString(3,doctor_id);
 pst.setString(4,aptTime);
 pst.setString(5,aptDate);
 pst.executeUpdate();
response.sendRedirect("bookAppointment.jsp");
 con.close();
 }
 catch(Exception e1)
 {out.print(e1);}
 
 %>
</body>
</html>