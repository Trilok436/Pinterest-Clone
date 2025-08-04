package CrudOperation.Controller;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import org.mindrot.jbcrypt.BCrypt;

import CrudOperation.Model.PintrestDao;


@WebServlet("/UpdatePass")
public class UpdatePass extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    public UpdatePass() {
        super();
    }

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String email = request.getParameter("email");
		String pass = request.getParameter("newPassword");
		String conpass = request.getParameter("Conpass");
		if(pass.equals(conpass)) {
			String hashPass = BCrypt.hashpw(pass, BCrypt.gensalt());
			PintrestDao dao = new PintrestDao();
			int i = dao.update(email , hashPass);
			if(i!=0) {
				HttpSession session = request.getSession();
				session.setAttribute("username", email);
				request.setAttribute("hello", "Congrats...!! Your password has been changed..");
				RequestDispatcher rd = request.getRequestDispatcher("Welcome.jsp");
				rd.forward(request, response);
			}
		}
		else {
			request.setAttribute("wrong", "Enter the matched password");
			RequestDispatcher rd = request.getRequestDispatcher("Update.jsp");
			rd.forward(request, response);			
		}
	}

}
