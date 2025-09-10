<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.util.List"
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
.book 
{

text-decoration:none;
}
table
{
margin:auto;
text-align:center;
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

<%
List<String> didList=(List<String>)session.getAttribute("didList");
List<String> aptDateList=(List<String>)session.getAttribute("aptDateList");
List<String> aptTimeList=(List<String>)session.getAttribute("aptTimeList");
List<String> aptStatusList=(List<String>)session.getAttribute("aptStatusList");



%>
<table border=1>
<tr>
<th> Appointment  Date </th>
<th>Appointment Time</th>
<th>Appointment Status</th>
<th>Booking</th>


</tr>
<%
for(int i=0;i<didList.size();i++)
{%>
<tr>

<td><%=aptDateList.get(i)%></td>
<td><%=aptTimeList.get(i)%></td>
<td class="status"><%=aptStatusList.get(i)%></td>
<td ><a id="booking" class="book"href="Final.jsp?aptDate=<%=aptDateList.get(i)%> &aptTime=<%=aptTimeList.get(i) %> ">Checking</a></td>




</tr>
<%
}
%>

</table>
<script type="text/javascript">
document.addEventListener("DOMContentLoaded",changeStatus)
function changeStatus()
{
	

	

	var rows=document.querySelectorAll("tr");
	rows.forEach(row=>
	{
	let statusCell=row.querySelector(".status");	
	let book=row.querySelector(".book");
	if(statusCell && book)
		{
		let status1=statusCell.textContent.trim();
		if(status1==="Available")
			{
			book.textContent="Book Now";
			
			book.style.color="blue";
			
			}
		else{
		book.textContent="Scheduled";
		book.style.pointerEvents="none";
		book.style.color="gray";
		
		}
	
		
	}
	
	}
	)
	
	
}
//for click

</script>



</body>
</html>