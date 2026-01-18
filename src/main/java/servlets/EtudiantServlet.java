package servlets;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

import java.sql.*;
import jakarta.servlet.http.*;
import connexion.connexionDB;
import java.util.ArrayList;

@WebServlet("/EtudiantServlet")
public class EtudiantServlet extends HttpServlet {

    @Override
   
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String message = request.getParameter("message");
        request.setAttribute("message", message);

        try (Connection con = connexionDB.getConnection()) {
            String sql = "SELECT * FROM etudiant ORDER BY id ASC";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            // on envoie le ResultSet directement à la JSP
            request.setAttribute("etudiants", rs);

            request.getRequestDispatcher("index.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?message=error");
        }
    }


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        String message = "error";
        
        if (action == null) {
            response.sendRedirect("index.jsp?message=error");
            return;
        }
        
//        Connection con = connexionDB.getConnection();
        
        try (Connection con = connexionDB.getConnection())  {
            
            if ("ajouter".equals(action)) {
                String sql = "INSERT INTO etudiant (nom, prenom, adresse, specialite) VALUES (?, ?, ?, ?)";
                PreparedStatement ps = con.prepareStatement(sql);
               
                    ps.setString(1, request.getParameter("nom"));
                    ps.setString(2, request.getParameter("prenom"));
                    ps.setString(3, request.getParameter("adresse"));
                    ps.setString(4, request.getParameter("specialite"));
                    
                    ps.executeUpdate();
                    response.sendRedirect("index.jsp?message=success");
                    return;
                    
//                    if (ps.executeUpdate() > 0) {
//                        message = "success";
//                    }
//               
//              response.sendRedirect("index.jsp?message=" + message);  
            }
            
            /* ===== RECHERCHER ===== */
            else if ("rechercher".equals(action)) {

                String sql = "SELECT * FROM etudiant WHERE id = ?";

                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, Integer.parseInt(request.getParameter("id")));

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    request.setAttribute("etudiant", rs);
                    request.getRequestDispatcher("index.jsp").forward(request, response);
                } else {
                    response.sendRedirect("index.jsp?message=error");
                }
            }
            
           
            else if ("modifier".equals(action)) {

            	int id = Integer.parseInt(request.getParameter("id"));
            	
                String sql = "UPDATE etudiant SET nom=?, prenom=?, adresse=?, specialite=? WHERE id=?";
                PreparedStatement ps = con.prepareStatement(sql);
                
                ps.setString(1, request.getParameter("nom"));
                ps.setString(2, request.getParameter("prenom"));
                ps.setString(3, request.getParameter("adresse"));
                ps.setString(4, request.getParameter("specialite"));
                ps.setInt(5, id);

                ps.executeUpdate();
                response.sendRedirect("index.jsp?message=modified");
                return;
            }
 
          
            
            /* ===== SUPPRIMER ===== */
            else if ("supprimer".equals(action)) {
            	
            	  // Récupérer le rôle depuis la session
            	
                HttpSession session = request.getSession(false);
                String role = (String) session.getAttribute("role");

                // Vérification des droits
                
                if (!"ADMIN".equals(role)) {
                    response.sendRedirect("index.jsp?message=forbidden");
                    return;
                }
                
                String sql = "DELETE FROM etudiant WHERE id=?";
                int id = Integer.parseInt(request.getParameter("id"));
                
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setInt(1, id);

                ps.executeUpdate();
                response.sendRedirect("index.jsp?message=deleted");
                return;
            } 
            
            else {
            	response.sendRedirect("index.jsp?message=error");
            }
            
            
            
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("index.jsp?message=error");
        }
        
        
        
    }

   
    }