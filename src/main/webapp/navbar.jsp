<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="log_nav.css">
</head>
<body>
	
	<div class="navbar">
    <div class="logo">Gestion Étudiants</div>

    <div class="user-info">
        Connecté : 
        <strong><%= session.getAttribute("user") %></strong>
        (<%= session.getAttribute("role") %>)
        |
        <a href="LogoutServlet">Déconnexion</a>
    </div>
</div>
	
	
	
</body>
</html>