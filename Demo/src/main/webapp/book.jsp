<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page 
    import="java.sql.*"
     %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
#dname
{
text-align:center;
font-weight:600;
color:blue;
}
</style>
</head>
<body>
<%
if(session.getAttribute("username")==null)
{
	response.sendRedirect("Login.jsp");
}

%>
<h2 id="dname">Dear <%=session.getAttribute("username") %> You are booking an Appointment with <%=request.getParameter("dname") %> </h2>


<%


String doctor_id =request.getParameter("id");
String dname=request.getParameter("dname");
String patient_id=session.getAttribute("uid").toString();

if(doctor_id!=null&& dname!=null)
{
	session.setAttribute("dname",dname);
	session.setAttribute("did",doctor_id);
	
}

%>
<form action="booking.jsp" >
<input type="date" name=date>

<button>Check Availibility</button>
</form>

</body>
</html>