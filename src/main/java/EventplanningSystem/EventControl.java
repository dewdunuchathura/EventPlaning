package EventplanningSystem;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class EventControl {
	
	private static boolean isSuccess;
	private static Connection con = null;
	private static Statement stmt = null;
	private static ResultSet rs = null;
	
	// inserting data
	
	public static boolean insertdata(String fullname, int contact_number, String email, String message) {
		
		boolean isSuccess = false;
		
		try {
			//DB CONNECTION CALL
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			
			// SQL QUERY
	        String sql = "INSERT INTO contact (fullname, contact_number, email, message) VALUES ('" 
                    + fullname + "', '" 
                    + contact_number + "', '" 
                    + email + "', '" 
                    + message + "')";
	        int rs = stmt.executeUpdate(sql);
			if (rs >0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
		}catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	public static List<Eventmodel> getById (String Id){
		
		int convertedID =Integer.parseInt(Id);
		
		ArrayList <Eventmodel> event = new ArrayList<>();
		
		try {
			//DBconnection
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from contact where id '"+convertedID+"'";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String fullname =rs.getString(2);
				int contact_number = Integer.parseInt(rs.getString(3));
				String email =rs.getString(4);
				String message =rs.getString(5);
				
				Eventmodel em = new Eventmodel(id,fullname,contact_number,email,message);
				event.add(em);
				
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
			
		}
		return event;
		
	}
	
	//GerAll
	
	public static List<Eventmodel> getAllEvent (){
		
		ArrayList <Eventmodel> events = new ArrayList<>();
		
		try {
			//DBconnection
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			
			//Query
			String sql = "select * from contact";
			
			rs = stmt.executeQuery(sql);
			
			while(rs.next()) {
				int id = rs.getInt(1);
				String fullname =rs.getString(2);
				int contact_number = Integer.parseInt(rs.getString(3));
				String email =rs.getString(4);
				String message =rs.getString(5);
				
				Eventmodel em = new Eventmodel(id,fullname,contact_number,email,message);
				events.add(em);
				
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
			
		}
		return events;
	}
	
    //Update data
	public static boolean updatedata(String id,String fullname,int contact_number,String email,String message) {
		try {
			//DBconnection
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			
			String sql= "update contact set fullname='"+fullname+"',contact_number='"+contact_number+"',email='"+email+"',message='"+message+"'"
					+"where id= '"+id+"'";
			
			int rs =stmt.executeUpdate(sql);
			
			if (rs >0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
			
}
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
		
	}
	
	// DELETE DATA
	
	public static boolean deletedata(String id) {
		int convID = Integer.parseInt(id);
		try {
			//DBconnection
			con=DBconnection.getConnection();
			stmt=con.createStatement();
			String sql ="delete from contact where id = '"+convID+"'";
			
			int rs = stmt.executeUpdate(sql);
			if (rs >0) {
				isSuccess = true;
			}
			else {
				isSuccess = false;
			}
			
		}
		catch(Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
		
	
	
	
	
}
