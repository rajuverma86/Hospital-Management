<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>Hello world</h1>
<%
String mobile=(String)request.getParameter("Name");

String pass=(String)request.getParameter("password");
String url="jdbc:mysql://localhost:3306/patients";
String username="root";
String password="Raju986&";
String query1="select mobile_no from patients_data where mobile_no=?";

String query2="select password1 from patients_data where mobile_no=?";
String query3="select fname from patients_data where fname=?";
String query4="select password1 from patients_data where fname=?";

try{
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection(url,username,password);

PreparedStatement st=con.prepareStatement(query1);
PreparedStatement pst=con.prepareStatement(query2);
PreparedStatement pst1=con.prepareStatement(query3);
PreparedStatement pst2=con.prepareStatement(query4);

st.setString(1,mobile);
pst.setString(1,mobile);
pst1.setString(1,mobile);
pst2.setString(1,mobile);


ResultSet rs=st.executeQuery();
ResultSet rs1=pst.executeQuery();
ResultSet rs2=pst1.executeQuery();
ResultSet rs3=pst2.executeQuery();
if(rs.next()&&rs1.next())
{
	String s1=rs.getString(1);
String s2=rs1.getString(1);
	if(s1.equals(mobile) && s2.equals(pass))
	{
	response.sendRedirect("Register.html");
	}

	else{
		out.print("Sorry! Wrong username or password");

	}

	
	

}
else if(rs2.next()&&rs3.next())
{
	String s1=rs2.getString(1);
String s2=rs3.getString(1);
	if(s1.equals(mobile) && s2.equals(pass))
	{
		response.sendRedirect("hospital.html");
	}
	else
	{
		out.println("Wrong Username or password!");
	}


}
else
{
	out.print("Sorry!");
}


}
catch(Exception e)
{
	out.print(e.getMessage());
}
%>

</body>
</html>