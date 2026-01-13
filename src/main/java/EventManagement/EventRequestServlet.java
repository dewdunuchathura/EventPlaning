package EventManagement;

import java.io.IOException;
import java.sql.Connection;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import EventplanningSystem.DBconnection;


@WebServlet("/EventRequestServlet")
public class EventRequestServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String eventDetails = request.getParameter("eventDetails");
        int participantCount = Integer.parseInt(request.getParameter("participantCount"));

        try {
            Connection con = DBconnection.getConnection();
            Statement stmt = con.createStatement();

            String sql = "INSERT INTO event_requests (name, email, mobile, event_details, participant_count) VALUES ('"
                    + name + "', '" + email + "', '" + mobile + "', '" + eventDetails + "', '" + participantCount + "')";

            int result = stmt.executeUpdate(sql);

            if (result > 0) {
                response.sendRedirect("EventUiServlet");
            } else {
                response.sendRedirect("error.jsp");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("error.jsp");
        }
    }
}
