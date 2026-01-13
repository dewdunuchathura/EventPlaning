package EventManagement;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/EventUiServlet")
public class EventUiServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	    // Check for existing session
	    javax.servlet.http.HttpSession session = request.getSession(false);
	    
	    if (session == null || session.getAttribute("user") == null) {
	        response.sendRedirect("login.jsp"); // Or your login page
	        return;
	    }

	    List<EventManageModel> allEvents = EventManageControl.getAllEvents();
	    request.setAttribute("allEvents", allEvents);

	    RequestDispatcher dispatcher = request.getRequestDispatcher("eventUserInterface.jsp");
	    dispatcher.forward(request, response);
	}
}
