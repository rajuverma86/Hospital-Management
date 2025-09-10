<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.sql.*"
    %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
    body{
     
        background-image: url("loginpage2.jpg");
    background-repeat: no-repeat;
    background-size: cover;
    }
#form1 form{
display:block;
margin:auto;
text-align:center;
padding:30px;
}
#form1 form input{
padding:10px;


}

.box-row{
    display: flex;
    flex-wrap: wrap;
    row-gap: 10px;
    justify-content: space-between;
    margin: 20px 30px;


}
.box-col{
    display: flex;
    flex-direction: column;
    gap:5px;
    padding: 15px 5px;
    background: #fff;
    max-width: 23%;
    min-width: 200px;
    z-index: 1;
        border: 2px solid red;
    
    box-shadow: 10px 10px 10px 5px aqua;
            border-top: 2px solid green;
    position:relative;
}
.box-col a{
    font-size: 13px;
    color: #fff;
    font-weight: 500;
}
#username
{
color:red;
font-weight:500;
text-align:center;
}
#book
{
margin-top:-20px;
color:blue;
font-weight:500;
text-align:center;

}
 .cox-book{
position:absolute;
width:100%;
background:rgba(0,0,0,0.7);
bottom:-20px;
display:none;
text-align:center;
text-decoration:none;
}

.box-col:hover .cox-book
{
display:block;
opacity:1;
font-size:16px;
bottom:0px;
transition:5s;
}

</style>
<body>
<h1 id="username">     Welcome <%=session.getAttribute("username") %>
</h1>
<br>
<h3 id="book">Book Your Appointment</h3>
<div class="box-row " >
        <div class="box-col">
            <h3>John, Cardiology</h3>
             <img src="doctor1.jpg"/>
             <a  class="cox-book" href="book.jsp?dname=John, Cardiology Specialist &id=1" >Book Now</a>
      
           
        </div>
        <div class="box-col">
            <h3>Jane, Pediatrics </h3>
             <img src="doctors2.jpg"/>
             <a class="cox-book" href="book.jsp?dname=Jane, Pediatrics &id=2">Book Now</a>
                       
             
        </div>
        <div class="box-col">
            <h3>Emily, Orthopedics</h3>
             <img src="doctor3.jpg"/>
             <a class="cox-book" href="book.jsp?dname=Emily, Orthopedics Specialist &id=3">Book Now</a>
                     
             
        </div>
        <div class="box-col">
            <h3>Michael, Dermatology</h3>
             <img src="doctor4.jpg"/>
            
             
             <a class="cox-book" href="book.jsp?dname=Micheal, Dermatology Specialist &id=4">Book Now</a>
        </div>
        
     </div>
     <div class="box-row " >
        <div class="box-col">
            <h3>Sarah, Neurology</h3>
             <img src="doctor5.jpg"/>
             <a class="cox-book" href="book.jsp?dname=Sarah, Neurology Specialist &id=5">Book Now</a>

                                     
             
        </div>
        <div class="box-col">
            <h3>David, Gastroenterology</h3>
             <img src="doctor6.jpg"/>
             <a class="cox-book" href="book.jsp?dname=David, Gastroenterology Specialist &id=6">Book Now</a>
                               
             
        </div>
        <div class="box-col">
            <h3>Linda, Psychiatry</h3>
             <img src="doctor71.jpg"/>
             <a class="cox-book" href="book.jsp?dname=Linda, Psychiatry &id=7">Book Now</a>
                                   
             
        </div>
        <div class="box-col">
            <h3>James, Ophthalmology</h3>
             <img src="doctor8.jpg"/>
             <a class="cox-book" href="book.jsp?dname=James, Ophthalmology Specialist &id=8">Book Now</a>
                   
             
        </div>
        
     </div>

<%

response.setHeader("Cache-Cantrol","no-cache,no-store,must-revalidate");

if(session.getAttribute("username")==null)
{
	response.sendRedirect("Login.jsp");
}

%>


</body>
</html>