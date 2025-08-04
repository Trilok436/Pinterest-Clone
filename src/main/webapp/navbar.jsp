<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>PintrestNavbar</title>
<link rel="stylesheet" href="Styling/Navbar.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-LN+7fdVzj6u52u30Kp6M/trliBMCMKTyK833zpbD+pXdCLuTusPj697FH4R/5mcr" crossorigin="anonymous">
</head>

<body>
  <nav class="navbar navbar-expand-lg bg-body-tertiary">
 <div class="navdiv container-fluid">
  <div class="subnav">
  <div class="container" >
  <a class="navbar-brand" href="Welcome.jsp">
      <img src="Image/logo.png" alt="Logo" width="30" height="24" class="d-inline-block align-text-top">
      Pintrest
    </a>
    </div>
    <a href="#" class="nav-link" >Explore</a>
  </div>
  <form class="d-flex" action="searchservlet" method="post">
      <input class="form-control me-2 border border-dark" type="search" placeholder="Search" name="query" aria-label="Search"/>
      <button class="btn btn-outline-success bg-light text-dark border border-dark" type="submit">Search</button>
    </form>
  <div class="subnav">
     <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="#">About</a>
        </li>
        <li class="nav-item">
          <a class="nav-link" href="#">Businesses</a>
        </li>
        <li class="nav-item">
          <a class="nav-link active" href="Create.jsp" >Create</a>
        </li>
      </ul>
      <a class="btn btn-outline-success me-2 bg-danger text-white border border-white" href="Login.jsp" >Log In</a>
    <a class="btn btn-sm btn-outline-secondary bg-light text-dark border border-white"  href="register.jsp">Sign Up</a>
  </div>
 </div>
 </nav>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.7/dist/js/bootstrap.bundle.min.js" integrity="sha384-ndDqU0Gzau9qJ1lfW4pNLlhNTkCfHzAVBReH9diLvGRem5+R9g2FzA8ZGN954O5Q" crossorigin="anonymous"></script>
</body>
</html>