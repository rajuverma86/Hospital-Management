

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="Register.css">
<style>.mob #res{
	margin-left:70px;
	margin-top:5px;
	
	
}
.mob #result{
	margin-left:70px;
	margin-top:5px;
	
	
}
</style>
</head>

<body>
<input type="hidden" value="<%=request.getAttribute("status") %>" id="status">
      <div class="container">
        <h1>New Patient Registration</h1>
        <h6>Please fill in the form below</h6>
        <form method="post" action="Register">
<div class="name">
    <h4>Patient Name</h4>
    <input type="text" name="first" placeholder="First Name" required>
    
    <input type="text" name="last" placeholder="Last Name" required>
  
    <h5>Gender</h5>
   <select aria-placeholder="Please Select" name="gender">
    <option>Please Select</option>                    
    <option>Male</option>
    <option>Female</option>
</select>   

</div>
<div class="dob">
    <h4>Date Of Birth</h4>
    <br/>
    <input type="date" placeholder="" name="dob">
   
</div>
<div class="mob">
    <h4>Mobile Number</h4>
    <input type=""  onkeyup="val(this)"  name="mobile">
    
     <div id="res"></div>
    <div id="result"></div>
    
    
</div>
<div class="password">
<h3>Password</h3>
<input type="password" name="password" >

</div>
<div class="confirm-password">

    <h3>Confirm Password</h3>
<input type="password" name="confirm-password" >

</div>
<button type="submit" class="btn">Submit</button>
<div class="login">
    <span>Already registered? </span>
<a href="Login.jsp">Login</a>
</div>
    
        </form>
      </div>          
      <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>  
      <link rel="stylesheet" href="alert/dist/sweetalert.css">  
      <script type="text/javascript">
      var status=document.getElementById("status").value;
      if(status=="success")
    	  {
    	  swal("Congrats","Account Created Succesfully","success");
    	  
    	  }
      if(status=="failed"){	
    	  
    	  swal("Sorry","Mobile Number Already Exist","error");
      }
    if(status=="wrong"){	
    	  
    	  swal("Sorry","Password does not match","error");
      }
      
   //   JAVASCRIPT FOR MOBILE NUMBER
      
      document.getElementById('res').style.color="red";
      document.getElementById('result').style.color="blue";

function val(x){
  if(isNaN(x.value)){
      document.getElementById('res').innerText="Please enter Numbers Only";
  }
  else{
      document.getElementById('res').innerText="";
if(x.value.length>10)
{
  document.getElementById('result').innerText="Please enter ten digits  Only";

} else
{
  document.getElementById('result').innerText="";

}
  }
}
      </script>                                                                                        
</body>
</html>