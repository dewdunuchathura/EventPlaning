package EventManagement;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/RequestGetAllServlet")
public class RequestGetAllServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<EventRequestModel> requestList = EventManageControl.getAllRequests();
        request.setAttribute("requestList", requestList);
        RequestDispatcher dispatcher = request.getRequestDispatcher("requestDashboard.jsp");
        dispatcher.forward(request, response);
    }

}
