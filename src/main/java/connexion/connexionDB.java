package connexion;
import java.sql.*;
import java.sql.Connection;
import java.sql.DriverManager;

public class connexionDB {
	
	public static Connection getConnection() {
		
	 Connection con=null;
	 try {
		 Class.forName("com.mysql.cj.jdbc.Driver");
		 con=DriverManager.getConnection("jdbc:mysql://localhost:3306/etudiantJava","root","");
		 
	 }catch (Exception e) {
		 e.printStackTrace();
	 }
	 return con;
	}
  



public static void main(String[] args) {
    Connection c = getConnection();
    if (c != null) {
        System.out.println("La base de données est accessible.");
    } else {
        System.out.println("Échec de la connexion.");
    }
}
}