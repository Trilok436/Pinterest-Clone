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
	<h2 align="center">Update Your Post</h2>
	<br>
	<br>
	<div class="d-flex align-items-center justify-content-center ">
		<div class="container  p-5 my-5 border rounded-4" class="mydiv"
			style="background-color: white;">
			<h2 align="center">Pintrest</h2>
			<form action="UpdateController" method="post"
				enctype="multipart/form-data">
				<input type="number"
					value="<%=Integer.parseInt(request.getParameter("id"))%>" hidden=""
					name="id">
				<div class="row">
					<div class="mb-3 my-4 col">
						<input type="email" class="form-control" name="email"
							placeholder="email">
					</div>
					<div class="mb-3 my-4 col">
						<input type="text" class="form-control" name="caption"
							placeholder="Caption">
					</div>
				</div>
				<div class="row">
					<div class="mb-3 my-4 col">
						<input type="file" class="rounded-2 form-control" name="prUrl"
							accept="image/*">
					</div>
				</div>
				<div class="row">
					<div class="mb-3 my-4 col">
						<input type="text" class="form-control" name="imgname"
							placeholder="Enter Name of Image">
					</div>
					<div class="mb-3 my-4 col">
						<input type="text" class="form-control" name="category"
							placeholder="Category Of Image">
					</div>
				</div>
				<input class="rounded-2" type="submit">
			</form>
		</div>
	</div>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
		crossorigin="anonymous"></script>
</body>
</html>