<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link href='https://unpkg.com/boxicons@2.1.4/css/boxicons.min.css' rel='stylesheet'>

  <style>
    *{
        margin: 0;
        padding: 0;
        font-family: sans-serif;
    }
    body{
        background: red;
        background-image: url("loginpage1.jpg");
    background-repeat: no-repeat;
    background-size: cover;
    }
    .container{
        background: purple;
        text-align: center;
        justify-content: center;
        width: 400px;  
        height: 400px;
        align-items: center;
        margin-left: 50%;
        margin-top: 2%;
        border-radius: 10px;
padding: 20px 40px;
    }
 
    
    .input-box{
        position: relative;
        display:block;
    }
  .input-res
    {
    positon:absolute;
  margin-left:-100px;
  padding:0px;
    }
    
    .container h1{
        padding-top: 20px;
        color: #fff;
        font-size: 50px;
        text-shadow: 2px 4px 5px rgb(236, 249, 51);
    }
  .input-box input{
     
        height: 100%;
        width: 80%;
        background: transparent;
        margin: 20px 0px;
        border: none;
        outline: none;
        border-radius: 40px;
        border: 2px solid #fff;
        padding: 20px 20px 10px 20px;
        color: #fff;
        font-size: 16px;

    }
    .input-box input::placeholder{
        color: #fff;
        font-size: 16px;
    } 
    .forget-password a{
        color: #fff;
        margin-left: 200px;
        text-decoration: none;
    }
    .forget-password a:hover{
        text-decoration: underline;
    }
  .input-box i{
    color: #fff;
    font-size: 20px;
    position: absolute;
    right: 50px;
    top: 35px;
  }
  .btn button{
    width: 80%;
    height: 35px;
    color: black;
    border-radius: 50px;
    font-size: 25px;
    margin-top: 10px;
    font-weight: 500;
  }
  .btn button:hover{
    cursor: pointer;
    background: rgb(13, 233, 13);
    color: #fff;
  }
  .register-login{
    color: #fff;
    margin-top: 20px;
  }
  .register-login a{
    color: #fff;
    text-decoration: none;
  }
  .register-login a:hover{
    text-decoration: underline;
  }
  </style>
</head>
<body>
<input type="hidden" value="<%=request.getAttribute("status") %>" id="status">

    <div class="container">
        <form method="post" action="Login" >
        <h1>Login</h1>
        <div class="input-box">
            <input  type="text"  onkeyup="val(this)" placeholder="Enter Mobile Number" required name="Name">
            <i class='bx bxs-user'></i>
                    </div>
             <div id="res" class="input-res"></div>
        <div id="result" class="input-res"></div>

       
        <div class="input-box">
            <input type="password" placeholder="Password" required name="password">
            <i class='bx bxs-lock-alt' ></i>
        </div>
        <div class="forget-password"><a href="#">Forget Password</a></div>
        <div class="btn">
            <button type="submit">Login</button>
        </div>
        <div class="register-login">
            Don't have an account? <a href="Register.jsp">Register</a>
        </div>
        
    </form>
    </div>
          <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>  
      <link rel="stylesheet" href="alert/dist/sweetalert.css">  
      <script type="text/javascript">
      var status=document.getElementById("status").value;
      if(status=="failed")
    	  {
    	  swal("Sorry","Wrong Username or Password","error");    	  
    	  }

      //javascript for mobile number
      
       document.getElementById('res').style.color="red";
      document.getElementById('result').style.color="yellow";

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