package UserPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}


	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email = request.getParameter("email");
		String password = request.getParameter("password");
		
		try {
			List<UserModel> userlogin = UserController.loginValidate(email, password);
			if(userlogin != null && !userlogin.isEmpty()) {
				
				 if (email.equals("admin@gmail.com")) {
		                request.getSession().setAttribute("admin", userlogin.get(0));
		                response.sendRedirect("adminpanel.jsp");
		            } else {
		                request.getSession().setAttribute("user", userlogin.get(0));
		                response.sendRedirect("Home.jsp");
		            }

			}
			else {
				String alertMessage = "Invalid Credentials. Please try again.";
				response.getWriter().println("<script>alert('"+alertMessage+"');window.location.href='login.jsp'</script>");
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
	}

}
