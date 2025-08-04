<%@page import="Posts.model.Post"%>
<%@page import="java.util.ArrayList"%>
<%@page import="Posts.model.PostDao"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page session="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr"
	crossorigin="anonymous">
</head>
<body>
	<%@ include file="navbar.jsp"%>
	<%
	response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
	HttpSession session = request.getSession(false);
	String User1 = session != null ? (String) session.getAttribute("User") : null;
	if (User1 == null) {
		request.setAttribute("help", "!!Something went wrong");
		RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
		rd.forward(request, response);
		return;
	}
	%>
	<h1>
		Welcome :
		<%=User1%>
	</h1>
	<div id="carouselExampleAutoplaying" class="carousel slide"
		data-bs-ride="carousel">
		<div class="carousel-inner">
			<div class="carousel-item active">
				<div class="card text-bg-dark">
					<img src="Image/car1.jpg" class="card-img" alt="...">
					<div class="card-img-overlay">
						<h5 class="card-title">Car</h5>
						<p class="card-text">The cars we drive say a lot about us.” –
							Alexandra Paul.</p>
						<p class="card-text">
							<small>Fast and fabulous. 🏁</small>
						</p>
					</div>
				</div>
			</div>
			<div class="carousel-item">
				<div class="card text-bg-dark">
					<img src="Image/car.jpg" class="card-img" alt="...">
					<div class="card-img-overlay">
						<h5 class="card-title">Dog</h5>
						<p class="card-text">A dog is the only thing on earth that
							loves you more than you love yourself.</p>
						<p class="card-text">
							<small>There's a saying</small>
						</p>
					</div>
				</div>
			</div>
			<div class="carousel-item">
				<div class="card text-bg-dark">
					<img src="Image/tattoo.jpg" class="card-img" alt="...">
					<div class="card-img-overlay">
						<h5 class="card-title">Card title</h5>
						<p class="card-text">Surviving is the new art form. — Calvin
							and Hobbes by Bill Watterson.</p>
						<p class="card-text">
							<small>We are our choices.</small>
						</p>
					</div>
				</div>
			</div>
		</div>
		<button class="carousel-control-prev" type="button"
			data-bs-target="#carouselExampleAutoplaying" data-bs-slide="prev">
			<span class="carousel-control-prev-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Previous</span>
		</button>
		<button class="carousel-control-next" type="button"
			data-bs-target="#carouselExampleAutoplaying" data-bs-slide="next">
			<span class="carousel-control-next-icon" aria-hidden="true"></span> <span
				class="visually-hidden">Next</span>
		</button>
	</div>
	<a href="Logout"><button>Log Out</button></a>
	
	
	<%!PostDao dao = new PostDao();%>
	<%
	ArrayList<Post> ls = dao.show();
	%>
	
	
	
	<div class="container">
		<div class="row">
			<%
			for (Post ps : ls) {
			%>
			<div class="col-3 shadow m-3 p-3 rounded-4">
				<div>
					<img src="Image/<%=ps.getImgurl()%>"
						class="img-fluid rounded-4" style="height: 12rem" alt="...">
					<div class="card-body">
						<h5 class="card-title"><%=ps.getImgname()%></h5>
						<a href="detail.jsp?id=<%=ps.getId()%>"
							class="btn btn-primary">Detail</a> <a
							href="editUpdate.jsp?id=<%=ps.getId()%>"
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
										<a type="button"
											href="DeleteController?id=<%=ps.getId()%>"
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