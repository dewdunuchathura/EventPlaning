package manageAccount;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/AccountGetAllServlet")
public class AccountGetAllServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
	  protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	        
	        // Retrieve all accounts from the database
	        List<AccountUserModel> accounts = AccountController.getAllAccounts();

	        // Set the list of accounts as a request attribute
	        request.setAttribute("accounts", accounts);

	        // Forward the request to the JSP page for displaying the list
	        RequestDispatcher dispatcher = request.getRequestDispatcher("accountList.jsp");
	        dispatcher.forward(request, response);
	    }

}
