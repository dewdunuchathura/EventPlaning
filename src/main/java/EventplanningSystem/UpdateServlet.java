package EventplanningSystem;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String fullname = request.getParameter("fullname");
		int contact_number = Integer.parseInt(request.getParameter("contact_number"));
		String email = request.getParameter("email");
		String message = request.getParameter("message");
		
		boolean isTrue;
		isTrue = EventControl.updatedata(id, fullname, contact_number, email, message);
		
		if (isTrue == true) {
			List<Eventmodel> eventdetails = EventControl.getById(id);
			request.setAttribute("eventdetails", eventdetails);
			
			String alertMessage = "Data update successfull";
			response.getWriter().println("<script> alert( '"+alertMessage+"'); window.location.href='GetAllServlet'</script>");	
		}
		else {
			RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		}
		
	}

}
