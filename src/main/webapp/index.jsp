<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="connexion.connexionDB" %>
<%@ page import="java.util.ArrayList" %>

<%
response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate"); // HTTP 1.1
response.setHeader("Pragma", "no-cache"); // HTTP 1.0
response.setDateHeader("Expires", 0); // Proxies
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gestion des Étudiants</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<%@ include file="navbar.jsp" %>



<%
String msg = request.getParameter("message");
if ("success".equals(msg)) {
%>
    <div class="message success">✅ Étudiant ajouté avec succès</div>
<%
} else if ("modified".equals(msg)) {
%>
    <div class="message success">✅ Étudiant modifié avec succès</div>
<%
} else if ("deleted".equals(msg)) {
%>
    <div class="message success">✅ Étudiant supprimé avec succès</div>
<%
} else if ("error".equals(msg)) {
%>
    <div class="message error">❌ Erreur lors de l’opération</div>
<%
}else if ("forbidden".equals(msg)) {
%>
    <div class="message error">❌ Action interdite : vous n’avez pas les droits</div>
<%
}
%>

<%
String role = (String) session.getAttribute("role");
%>


<%
ResultSet etu = (ResultSet) request.getAttribute("etudiant");
if (etu != null) {
%>
<div class="modal-overlay">
    <div class="modal">
        <h3>Détails de l’étudiant</h3>

        <!-- Formulaire pour modifier -->
        <form action="EtudiantServlet" method="post">
            <!-- Code caché -->
            <input type="hidden" name="id" value="<%= etu.getInt("id") %>">

            <input type="text" name="nom" value="<%= etu.getString("nom") %>" required>
            <input type="text" name="prenom" value="<%= etu.getString("prenom") %>" required>
            <input type="text" name="adresse" value="<%= etu.getString("adresse") %>" required>
            <input type="text" name="specialite" value="<%= etu.getString("specialite") %>" required>

            <div class="modal-buttons">
            
            	<% if ("ADMIN".equals(role) || "ENSEIGNANT".equals(role)) { %>
               		 <button type="submit" name="action" value="modifier" class="action-btn modify-btn">Modifier</button>
                <% } %>
                
                <% if ("ADMIN".equals(role)) { %>
                	<button type="submit" name="action" value="supprimer" class="action-btn delete">supprimer</button>
               	<% } %>
               	
                <a href="index.jsp" class="close-btn">Fermer</a>
            </div>
        </form>
    </div>
</div>

<%
}
%>



<% if ("ADMIN".equals(role)) { %>
<!-- PREMIER CONTAINER : AJOUT -->
<div class="container add-container">
    <h2>Ajouter un étudiant</h2>
    
    <form action="EtudiantServlet" method="post">
        <input type="hidden" name="id" value="">
        
        <div class="form-row form-row-1">
            <input type="text" name="nom" placeholder="Nom" required>
            <input type="text" name="prenom" placeholder="Prénom" required>
        </div>
        
        <div class="form-row form-row-2">
            <input type="text" name="adresse" placeholder="Adresse" required>
        </div>
        
        <div class="form-row form-row-3">
            <input type="text" name="specialite" placeholder="Spécialité" required>
            <button type="submit" name="action" value="ajouter">Ajouter l'étudiant</button>
        </div>
    </form>
</div>
<% } %>


<!-- DEUXIÈME CONTAINER : LISTE + ACTIONS -->
<div class="container list-container">
    <h2>Mise à jour des étudiants</h2>
    
 
    
  <form action="EtudiantServlet" method="post">
    <div class="recherche">
        <input type="text" name="id" placeholder="Recherche par code étudiant" required>
        <button type="submit" name="action" value="rechercher" class="action-btn search">Rechercher</button>
    </div>
</form>

    
</div>

<!-- Script pour afficher/masquer le message automatiquement -->
<script>
document.addEventListener('DOMContentLoaded', function() {
    const message = document.querySelector('.message');
    
    if (message) {
        setTimeout(() => {
            message.classList.add('show');
        }, 100);

        setTimeout(() => {
            message.classList.remove('show');
            setTimeout(() => { message.remove(); }, 700);
        }, 4500);
    }
});
</script>

</body>
</html>

