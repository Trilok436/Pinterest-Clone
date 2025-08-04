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
	<%@ include file="navbar.jsp"%>
	<%
	String msg = (String) request.getAttribute("msg");
	String reset = (String) request.getAttribute("reset");
	%>
	<%
	String notvalid = (String) request.getAttribute("notvalid");
	String reg = (String) request.getAttribute("Reg");
	%>
	<%
	String help = (String) request.getAttribute("help");
	%>



	<div class="d-flex align-items-center justify-content-center ">
		<div class="container  p-5 my-5 border rounded-4" class="mydiv"
			style="background-color: white;">
			<h2 align="center" style="color: red;">Pintrest</h2>
			<form action="LoginServlet" method="post">
				<div class="row">
					<div class="mb-3 my-4 col">
						<input type="text" class="form-control" name="email"
							placeholder="Enter you email">
					</div>
					<div class="mb-3 my-4 col">
						<input type="password" class="form-control" name="password"
							placeholder="Enter password">
					</div>
				</div>
				<button type="submit" class="btn btn-primary">Log In</button>
			</form>
		</div>
	</div>
	<%
	if (msg != null && reset != null) {
	%>
	<h6 class="text-danger text-center">
		<%=msg%>
		<br> <a style="color: red" href="Reset.jsp"> <%=reset%>
		</a>
	</h6>
	<%
	}
	%>
	
	<%
	if (help != null) {
	%>
	<h6 class="text-danger text-center">
		<%=help%>
		<br>
	</h6>
	<%
	}
	%>

	<%
	if (notvalid != null && reg != null) {
	%>
	<h6 class="text-danger text-center">
		<%=notvalid%>
		<a style="color: red" href="register.jsp"> <%=reg%>
		</a>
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