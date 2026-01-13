package EventManagement;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EventUpdateServlet")
public class EventUpdateServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // Show the update form with existing data
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");
        EventManageModel event = EventManageControl.getSingleEventById(id);
        request.setAttribute("event", event);
        RequestDispatcher dispatcher = request.getRequestDispatcher("UpdateEvent.jsp");
        dispatcher.forward(request, response);
    }

    // Process form submission
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String id = request.getParameter("id");  // Event ID (this is not updated)
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String location = request.getParameter("location");
        String category = request.getParameter("category");
        String mediaImage = request.getParameter("mediaImage");
        String status = request.getParameter("status");
        String eventDate = request.getParameter("eventDate");
        String pricingStr = request.getParameter("pricing");

        try {
            // Convert pricing from string to double
            double pricing = Double.parseDouble(pricingStr);

            // Update event (passing id with other details)
            boolean isTrue = EventManageControl.updateEvent(id, title, description, location, category, mediaImage, status, eventDate, pricing);

            if (isTrue) {
                response.getWriter().println("<script>alert('Event updated successfully'); window.location.href='EventGetAllServlet';</script>");
            } else {
                RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
                dispatcher.forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            RequestDispatcher dispatcher = request.getRequestDispatcher("wrong.jsp");
            dispatcher.forward(request, response);
        }
    }
}
