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

	<form action="LoginServlet" method="post" class="login-box">
    <h2>Connexion</h2>

    <input type="text" name="username" placeholder="Nom d'utilisateur" required>
    <input type="password" name="password" placeholder="Mot de passe" required>

    <button type="submit">Se connecter</button>

	 <% 
	// Vérifie si le servlet a défini l'attribut "error"
	if ("true".equals(request.getAttribute("error"))) { 
	%>
	    <p class="error">Identifiants incorrects</p>
	<% 
	} 
	%>

</form>
	
</body>
</html>