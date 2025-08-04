<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">
body {
	background-image: url("Image/Screenshot 2025-07-02 221244.png");
	background-repeat: repeat-y;
}

.mydiv {
	background-color: white;
	box-shadow: 5px 4px 15px rgba(0, 0, 0, 0.9);
}
</style>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
	crossorigin="anonymous">
</head>
<body>
<%@include file="navbar.jsp" %>
	<h3>Enter your OTP</h3>
	<%
	String otp =(String) request.getAttribute("Otp");
	%>
	<%
	String email = (String) request.getAttribute("email");
	%>
<%
	String wrong = (String) request.getAttribute("wrong");
	%>
	
	
	<div class="d-flex align-items-center justify-content-center ">
		<div class="container  p-5 my-5 border rounded-4" class="mydiv"
			style="background-color: white;">
			<h2 align="center" style="color: red;">Pintrest</h2>
			<form action="otpCheck" method="post">
			<input type="hidden" name="email" value="<%=email %>" >
		<input type="hidden" name="orOtp" value="<%=otp%>">
				<div class="row">
					<div class="mb-3 my-4 col">
						<label class="form-label">Enter OTP</label> <input type="text"
			name="userotp" class="form-control">
					</div>
				</div>
				<p>Your account will be secure and safe here!!.</p>
		<br> <input type="submit" value="Send">
			<hr>
			</form>
		</div>
	</div>


	
	<%
	if (wrong != null) {
	%>
	<h6 class="text-danger text-center">
		<%=wrong%>
	</h6>
	<%
	}
	%>
<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
		crossorigin="anonymous"></script>
</body>
</html>