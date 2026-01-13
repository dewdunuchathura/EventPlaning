package EventplanningSystem;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBconnection {
	
	private static String url ="jdbc:mysql://localhost:3306/event"; 
	private static String user ="root"; 
	private static String pass ="8225"; 
	private static Connection con;
	
	public static Connection getConnection() {
		
		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection(url,user,pass);
			
		}
		catch(Exception e) {
			System.out.println("database not connected !");
			 e.printStackTrace();
		}
		return con;
		
	}
		

}
