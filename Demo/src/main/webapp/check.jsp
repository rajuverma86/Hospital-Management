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
body{
text-align:center;

}
h1
{
color:blue;
}
table{
margin:auto;
text-align:center ;

}
</style>
</head>
<body>
<h2>Hey <%=session.getAttribute("username") %> your appointments are:</h2>
<%
String patient_id=session.getAttribute("uid").toString();
String query="select * from appointments where patient_id=?";
String url="jdbc:mysql://localhost:3306/hospitalmanagement";
String username="root";
String password="Raju986&";
try{
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection(url,username,password);
PreparedStatement pst=con.prepareStatement(query);
pst.setString(1,patient_id);
ResultSet rs= pst.executeQuery();
%>
<table border=1>
<tr>
<th>Appointment Id</th>
<th>Doctor Id</th>
<th>Patient Id</th>
<th>Appointment Date</th>
<th>Appointment Time</th>
<th>Appointment Status</th>




</tr>
 <% 
while(rs.next())
{ %>
<tr>
<td><%=rs.getString(1) %></td>
<td><%=rs.getString(2) %></td>
<td><%=rs.getString(3) %></td>
<td><%=rs.getString(4) %></td>
<td><%=rs.getString(5) %></td>
<td><%=rs.getString(6) %></td>
</tr>



<%
}
%>
</table>
<%
con.close();
}
catch(Exception e1)
{
	out.print(e1);
}
%>
</body>
</html>