package manageAccount;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class AccountController {

    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert Account
    public static boolean insertAccount(String name, String email, String phone, String NIC, String password) {
        boolean isSuccess = false;
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "INSERT INTO user1 VALUES (0, '" + name + "', '" + email + "', '" + phone + "', '" + NIC + "', '" + password + "')";
            int result = stmt.executeUpdate(sql);

            isSuccess = result > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Delete Account
    public static boolean deleteAccount(String id) {
        int convID = Integer.parseInt(id);
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "DELETE FROM user1 WHERE id='" + convID + "'";
            int result = stmt.executeUpdate(sql);

            isSuccess = result > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    // Update Account
    public static boolean updateAccount(String id, String name, String email, String phone, String NIC, String password) {
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "UPDATE user1 SET name='" + name + "', email='" + email + "', phone='" + phone + "', NIC='" + NIC + "', password='" + password + "' WHERE id='" + id + "'";
            int result = stmt.executeUpdate(sql);

            isSuccess = result > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }
    
    public static AccountUserModel getAccountById(String id) {
        AccountUserModel user = null;
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM user1 WHERE id='" + id + "'";
            rs = stmt.executeQuery(sql);

            if (rs.next()) {
                int accountId = rs.getInt(1);
                String name = rs.getString(2);
                String email = rs.getString(3);
                String phone = rs.getString(4);
                String NIC = rs.getString(5);
                String password = rs.getString(6);
                
                user = new AccountUserModel(accountId, name, email, phone, NIC, password);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;
    }

    // Get All Accounts
    public static List<AccountUserModel> getAllAccounts() {
        ArrayList<AccountUserModel> userList = new ArrayList<>();
        try {
            con = DBConnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM user1";
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                int id = rs.getInt(1);
                String name = rs.getString(2);
                String email = rs.getString(3);
                String phone = rs.getString(4);
                String NIC = rs.getString(5);
                String password = rs.getString(6);

                AccountUserModel user = new AccountUserModel(id, name, email, phone, NIC, password);
                userList.add(user);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return userList;
    }
}
