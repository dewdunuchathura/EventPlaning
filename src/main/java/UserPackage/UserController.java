package UserPackage;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class UserController {
	
	//Connect DB
	private static boolean isSuccess;
	private static Connection con =null;
	private static Statement stmt =null;
	private static ResultSet rs =null;
			
			//Insert Data Function
			public static boolean insertdata(String name,String email,String phone,String NIC,String password) {
				
				boolean isSuccess = false;
				try {
					//DB CONNECTION CALL
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					
					//SQL QUERY
					String sql = "insert into user1 values(0,'"+name+"','"+email+"','"+phone+"','"+NIC+"','"+password+"')";
					int rs = stmt.executeUpdate(sql);
					if(rs>0) {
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
			
			//Login Validate
			public static List<UserModel> loginValidate(String email,String password){
				
				ArrayList<UserModel> user = new ArrayList<>();
				
				try {
					//DB CONNECTION CALL
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					
					String sql = "select * from user1 where email= '"+email+"' and password='"+password+"'";
					 rs = stmt.executeQuery(sql);
					
					if(rs.next()) {
						int id = rs.getInt(1);
						String name = rs.getString(2);
						String email1 = rs.getString(3);
						String phone = rs.getString(4);
						String NIC = rs.getString(5);
						String password1 = rs.getString(6);
						
						UserModel u = new UserModel(id,name,email1,phone,NIC,password1);
						user.add(u);
					}
					
				}catch(Exception e) {
					e.printStackTrace();
				}
				return user;
			}
			
			//Display user
			public static List<UserModel> userProfile(String Id){
				int convertID = Integer.parseInt(Id);
				
				ArrayList<UserModel> user = new ArrayList<>();
				
				try {
					//DB CONNECTION CALL
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					
					String sql = "select * from user1 where id= '"+convertID+"' ";
					rs = stmt.executeQuery(sql);
					
					if(rs.next()) {
						int id = rs.getInt(1);
						String name = rs.getString(2);
						String email = rs.getString(3);
						String phone = rs.getString(4);
						String NIC = rs.getString(5);
						String password = rs.getString(6);
						
						UserModel u = new UserModel(id,name,email,phone,NIC,password);
						user.add(u);
				    }
			   }catch(Exception e) {
					e.printStackTrace();
				}
				return user;

	        }
			
			//User Profile Update
			public static boolean updateprofile(String id,String name,String email,String phone,String NIC,String password) {
				try {
					//DBConnection
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					
					//SQL Query
					String sql ="update user1 set name='"+name+"',email='"+email+"',phone='"+phone+"',NIC='"+NIC+"',password='"+password+"'"
							+ "where id='"+id+"'";
					
					int rs = stmt.executeUpdate(sql);
					
					if(rs>0) {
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
			
			//GetById
			public static List<UserModel> getById (String Id){
				
				int convertedID = Integer.parseInt(Id);
				
				ArrayList <UserModel> user = new ArrayList<>();
				
				try {
					//DBConnection
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					
					//Query
					String sql = "select * from user1 where id'"+convertedID+"'";
					
					rs = stmt.executeQuery(sql);
					
					while(rs.next()) {
						int id = rs.getInt(1);
						String name = rs.getString(2);
						String email = rs.getString(3);
						String phone = rs.getString(4);
						String NIC = rs.getString(5);
						String password = rs.getString(6);
						
						UserModel us = new UserModel(id,name,email,phone,NIC,password);
						user.add(us);
						
					}
				}
				catch(Exception e) {
					e.printStackTrace();
				}
				return user;
			}
			
			//Delete Data
			public static boolean deleteAccount(String id) {
				int convID = Integer.parseInt(id);
				try {
					//DBConnection
					con=DBConnection.getConnection();
					stmt=con.createStatement();
					
					String sql = "delete from user1 where id='"+convID+"'";
					
		            int rs = stmt.executeUpdate(sql);
					
					if(rs>0) {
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
