package EventManagement;

import java.io.IOException;
import java.util.List;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EventEditServlet")
public class EventEditServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String id = request.getParameter("id");

        List<EventManageModel> events = EventManageControl.getEventById(id);
        if (events != null && !events.isEmpty()) {
            EventManageModel event = events.get(0);
            request.setAttribute("event", event);

            RequestDispatcher dispatcher = request.getRequestDispatcher("UpdateEvent.jsp");
            dispatcher.forward(request, response);
        } else {
            response.getWriter().println("<script>alert('Event not found'); window.location.href='EventGetAllServlet';</script>");
        }
    }
}
