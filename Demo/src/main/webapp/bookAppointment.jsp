<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Appointment booked with <%=session.getAttribute("dname") %> on <%=session.getAttribute("aptDate") %> at <%=session.getAttribute("aptTime") %></h1>
<form action="check.jsp">
<button>Check your appointments</button>
</form>
<form action="Appointment.jsp">
<button>Book More Appointments</button>
</form>
<form action="hospital.html">
<button>HomePage</button>
<h3>Thankyou for Choosing Us</h3>
</form>
</body>
</html>