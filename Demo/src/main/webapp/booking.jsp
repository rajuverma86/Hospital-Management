<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.sql.*"
    import="java.time.LocalTime"
    import="java.time.format.DateTimeFormatter"
    import="java.util.List"
    import="java.util.ArrayList"
    %>
   
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

<%
String doctor_id=session.getAttribute("did").toString();

String date=request.getParameter("date");
if(date!=null)
{
	session.setAttribute("adate",date);
}


String query="select doctor_id,appointment_date from appointments where doctor_id=? and appointment_date=?";
String url="jdbc:mysql://localhost:3306/hospitalmanagement";
String username="root";
String password="Raju986&";
try{
Class.forName("com.mysql.jdbc.Driver");
Connection con=DriverManager.getConnection(url,username,password);
PreparedStatement pst=con.prepareStatement(query);
pst.setString(1,doctor_id);
pst.setString(2,date);
ResultSet rs=pst.executeQuery();

if(!rs.next())
{
	String query1="insert into appointments (doctor_id,appointment_date,appointment_time,aptstatus) values(?,?,?,?)";
	PreparedStatement pst1=con.prepareStatement(query1);
	LocalTime startTime=LocalTime.of(10,0);
	LocalTime endTime=LocalTime.of(16,0);
	DateTimeFormatter timeFormatter=DateTimeFormatter.ofPattern("HH:MM:SS");
	while(startTime.isBefore(endTime))
	{
		pst1.setString(1,doctor_id);
		pst1.setString(2,date);
		pst1.setString(3,startTime.toString());
		pst1.setString(4,"Available");
		pst1.executeUpdate();
		startTime=startTime.plusHours(1);
		
	}
	List<String> didList=new ArrayList<>();
	List<String> aptDateList=new ArrayList<>();
	List<String> aptTimeList=new ArrayList<>();
	List<String> aptStatus=new ArrayList<>();
	String query2="select doctor_id,appointment_date,appointment_time,aptstatus from appointments where doctor_id=? and appointment_date=?";
	PreparedStatement pst2=con.prepareStatement(query2);
	pst2.setString(1,doctor_id);
	pst2.setString(2,date);
	ResultSet rs2=pst2.executeQuery();
	while(rs2.next())
	{
		 didList.add(rs2.getString(1));
	aptDateList.add(rs2.getString(2));
	 aptTimeList.add(rs2.getString(3));
		 aptStatus.add(rs2.getString(4));
		
	}
	session.setAttribute("didList",didList);
	session.setAttribute("aptDateList",aptDateList);
	session.setAttribute("aptTimeList",aptTimeList);
	session.setAttribute("aptStatusList",aptStatus);
	response.sendRedirect("finalbook.jsp");
	

	
	con.close();
}
else
{
	List<String> didList=new ArrayList<>();
	List<String> aptDateList=new ArrayList<>();
	List<String> aptTimeList=new ArrayList<>();
	List<String> aptStatus=new ArrayList<>();
	String query2="select doctor_id,appointment_date,appointment_time,aptstatus from appointments where doctor_id=? and appointment_date=?";
	PreparedStatement pst2=con.prepareStatement(query2);
	pst2.setString(1,doctor_id);
	pst2.setString(2,date);
	ResultSet rs2=pst2.executeQuery();
	while(rs2.next())
	{
		 didList.add(rs2.getString(1));
	aptDateList.add(rs2.getString(2));
	 aptTimeList.add(rs2.getString(3));
		 aptStatus.add(rs2.getString(4));
		
	}
	session.setAttribute("didList",didList);
	session.setAttribute("aptDateList",aptDateList);
	session.setAttribute("aptTimeList",aptTimeList);
	session.setAttribute("aptStatusList",aptStatus);
	response.sendRedirect("finalbook.jsp");
	
}
}
catch(Exception e1)
{
	out.print(e1);
}

%>
</body>
</html>