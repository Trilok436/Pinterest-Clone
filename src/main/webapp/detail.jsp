<%@page import="java.util.ArrayList"%>
<%@page import="Posts.model.Post"%>
<%@page import="Posts.model.PostDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
	crossorigin="anonymous">
</head>
<body>
	<%@ include file="navbar.jsp"%>
	<%
	int id = Integer.parseInt(request.getParameter("id"));
	PostDao dao = new PostDao();
	Post ps = dao.detail(id);
	ArrayList<Post> ls = dao.detailemail(ps.getEmail());
	if (ps != null) {
	%>
	<div class="container my-5 shadow-lg p-3 mb-5 bg-body-tertiary rounded-5">
		<div class="row">
			<div class="col-5">
				<img src="Image\<%=ps.getImgurl()%>"
					class="card-img-top col" alt="..." style="width: 500px">
			</div>
			<div class="col-5">
				<h3 class="card-title"><%=ps.getImgname()%></h3>
				<h4 class="card-title"><%=ps.getCategory()%></h4>
				<h5>
					© He posted photo
					<%=ps.getEmail()%></h5>
				<p class="card-text"height: 100px"><%=ps.getCaption()%></p>
			</div>
		</div>
	</div>

	<%
	}
	%>


	<h2>
		Other Posts of
		<%=ps.getEmail()%></h2>

	<div class="container">
		<div class="row">
			<%
			for (Post ss : ls) {
			%>
			<div class="col-3 shadow m-3 p-3 rounded-4">
				<div>
					<img src="Image/<%=ss.getImgurl()%>" class="img-fluid rounded-4"
						style="height: 12rem" alt="...">
					<div class="card-body">
						<h5 class="card-title"><%=ss.getImgname()%></h5>
						<a href="detail.jsp?id=<%=ss.getId()%>" class="btn btn-primary">Detail</a>
						<a href="editUpdate.jsp?id=<%=ss.getId()%>"
							class="btn btn-outline-dark rr">Update</a>
						<button type="button" class="btn btn-danger rr"
							data-bs-toggle="modal" data-bs-target="#exampleModal">
							delete</button>
						<div class="modal fade" id="exampleModal" tabindex="-1"
							aria-labelledby="exampleModalLabel" aria-hidden="true">
							<div class="modal-dialog">
								<div class="modal-content">
									<div class="modal-header">
										<h1 class="modal-title fs-5" id="exampleModalLabel" class="rr">Are
											you sure..? think again!!</h1>
										<button type="button" class="btn-close rr"
											data-bs-dismiss="modal" aria-label="Close"></button>
									</div>
									<div class="modal-body">you will not access it again</div>
									<div class="modal-footer">
										<button type="button" class="btn btn-secondary rr"
											data-bs-dismiss="modal">No</button>
										<a type="button" href="DeleteController?id=<%=ss.getId()%>"
											class="btn btn-primary">Yes delete the data</a>
									</div>
								</div>
							</div>
						</div>
					</div>
				</div>
			</div>

			<%
			}
			%>
		</div>
	</div>




	<%@ include file="Footer.jsp"%>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q"
		crossorigin="anonymous"></script>
</body>
</html>