package EventManagement;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/EventDeleteServlet")
public class EventDeleteServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Placeholder for potential GET handling, if required for additional functionality.
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        boolean isTrue = false;

        // Call the delete method from EventManageControl to delete the event by its ID
        isTrue = EventManageControl.deleteEvent(id);

        if (isTrue) {
            String alertMessage = "Event Deleted Successfully!";
            response.getWriter().println("<script>alert('" + alertMessage + "'); window.location.href='EventGetAllServlet';</script>");
        } else {
            // If deletion fails, show event details on error page
            List<EventManageModel> eventDetails = EventManageControl.getEventById(id);
            request.setAttribute("eventDetails", eventDetails);

            // Forward to a "wrong.jsp" page showing error details
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
