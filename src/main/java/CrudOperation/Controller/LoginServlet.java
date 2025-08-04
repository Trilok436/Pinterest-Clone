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

import CrudOperation.Model.Pintrest;
import CrudOperation.Model.PintrestDao;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public LoginServlet() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		String email = request.getParameter("email");
		String pass = request.getParameter("password");
		PintrestDao dao = new PintrestDao();
		Pintrest us = dao.getInfo(email);
		if (us != null) {
			if (BCrypt.checkpw(pass, us.getPassword())) {
				HttpSession session = request.getSession();
				session.setAttribute("User", us.getEmail());
				request.setAttribute("hello", "Congrats...!! Your password has been changed..");
				RequestDispatcher rd = request.getRequestDispatcher("Welcome.jsp");
				rd.forward(request, response);
			} else {
				System.out.println(us.getEmail());
				System.out.println(us.getPassword());
				request.setAttribute("msg", "invalid username or password !!");
				request.setAttribute("reset", "!!Forget Password");
				RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
				rd.forward(request, response);
			}
		} else {
			request.setAttribute("notvalid", "This account not exists... !!");
			request.setAttribute("Reg", "Register Your Account...!!");
			RequestDispatcher rd = request.getRequestDispatcher("Login.jsp");
			rd.forward(request, response);
		}
	}

}
