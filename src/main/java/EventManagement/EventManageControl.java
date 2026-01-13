package EventManagement;

import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import EventplanningSystem.DBconnection;

public class EventManageControl {

    private static boolean isSuccess;
    private static Connection con = null;
    private static Statement stmt = null;
    private static ResultSet rs = null;

    // Insert event
    public static boolean insertEvent(String title, String description, String location, String category,
                                      String mediaImage, String status, Timestamp eventDate, double pricing) {

        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "INSERT INTO events (title, description, location, category, media_image, status, event_date, pricing) VALUES ('"
                    + title + "', '" + description + "', '" + location + "', '" + category + "', '" + mediaImage + "', '"
                    + status + "', '" + eventDate + "', '" + pricing + "')";

            int rs = stmt.executeUpdate(sql);

            isSuccess = rs > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    // Get event by ID
    public static List<EventManageModel> getEventById(String id) {
        int convertedId = Integer.parseInt(id);
        ArrayList<EventManageModel> events = new ArrayList<>();

        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM events WHERE id = '" + convertedId + "'";
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                EventManageModel em = new EventManageModel(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("location"),
                        rs.getString("category"),
                        rs.getString("media_image"),
                        rs.getString("status"),
                        rs.getTimestamp("event_date"),
                        rs.getDouble("pricing")
                );

                events.add(em);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return events;
    }
    
 // Get a single event by ID (returning a single object, not list)
    public static EventManageModel getSingleEventById(String id) {
        EventManageModel event = null;
        int convertedId = Integer.parseInt(id);  // Convert id from string to int

        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM events WHERE id = '" + convertedId + "'";
            rs = stmt.executeQuery(sql);

            if (rs.next()) {
                event = new EventManageModel(
                    rs.getInt("id"),
                    rs.getString("title"),
                    rs.getString("description"),
                    rs.getString("location"),
                    rs.getString("category"),
                    rs.getString("media_image"),
                    rs.getString("status"),
                    rs.getTimestamp("event_date"),
                    rs.getDouble("pricing")
                );
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return event;  // Return null if no event is found
    }


    // Get all events
    public static List<EventManageModel> getAllEvents() {
        ArrayList<EventManageModel> events = new ArrayList<>();

        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM events";
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                EventManageModel em = new EventManageModel(
                        rs.getInt("id"),
                        rs.getString("title"),
                        rs.getString("description"),
                        rs.getString("location"),
                        rs.getString("category"),
                        rs.getString("media_image"),
                        rs.getString("status"),
                        rs.getTimestamp("event_date"),
                        rs.getDouble("pricing")
                );

                events.add(em);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return events;
    }

    // Update event
    public static boolean updateEvent(String id, String title, String description, String location, String category,
            String mediaImage, String status, String eventDate, double pricing) {
			try {
			con = DBconnection.getConnection();
			stmt = con.createStatement();
			
			// Update query does not change 'id'
			String sql = "UPDATE events SET title='" + title + "', description='" + description + "', location='" + location +
			"', category='" + category + "', media_image='" + mediaImage + "', status='" + status +
			"', event_date='" + eventDate + "', pricing='" + pricing + "' WHERE id='" + id + "'";
			
			int rs = stmt.executeUpdate(sql);
			isSuccess = rs > 0;
			
			} catch (Exception e) {
			e.printStackTrace();
			}
			
			return isSuccess;
			}


    // Delete event
    public static boolean deleteEvent(String id) {
        int convId = Integer.parseInt(id);
        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "DELETE FROM events WHERE id = '" + convId + "'";
            int rs = stmt.executeUpdate(sql);

            isSuccess = rs > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }
    
    
    // Insert event request
    public static boolean insertRequest(String name, String email, String mobile, String eventDetails, int participantCount) {
        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "INSERT INTO event_requests (name, email, mobile, event_details, participant_count) VALUES ('"
                    + name + "', '" + email + "', '" + mobile + "', '" + eventDetails + "', '" + participantCount + "')";

            int result = stmt.executeUpdate(sql);
            isSuccess = result > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    // Get all event requests
    public static List<EventRequestModel> getAllRequests() {
        ArrayList<EventRequestModel> requests = new ArrayList<>();

        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "SELECT * FROM event_requests";
            rs = stmt.executeQuery(sql);

            while (rs.next()) {
                EventRequestModel req = new EventRequestModel(
                		rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getString("mobile"),
                        rs.getString("event_details"),
                        rs.getInt("participant_count"),
                        rs.getString("status"),
                        rs.getDouble("total_price")
                );
                requests.add(req);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return requests;
    }

    // Delete event 
    public static boolean deleteRequestById(int id) {
        boolean isSuccess = false;

        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "DELETE FROM event_requests WHERE id = " + id;
            int result = stmt.executeUpdate(sql);

            isSuccess = result > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return isSuccess;
    }

    
    public static boolean updateRequestStatusAndPrice(int id, String status, double totalPrice) {
        boolean isSuccess = false;
        try {
            con = DBconnection.getConnection();
            stmt = con.createStatement();

            String sql = "UPDATE event_requests SET status = '" + status + "', total_price = '" + totalPrice + "' WHERE id = " + id;
            int result = stmt.executeUpdate(sql);

            isSuccess = result > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return isSuccess;
    }

    
    
}
