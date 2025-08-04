package Posts.Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;

import Posts.model.Post;
import Posts.model.PostDao;

@WebServlet("/UpdateController")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	public UpdateServlet() {
		super();
	}

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		Part pt = request.getPart("prUrl");
		int id = Integer.parseInt(request.getParameter("id"));
		String imgName = pt.getSubmittedFileName();
		String caption = request.getParameter("caption");
		String email = request.getParameter("email");
		String category = request.getParameter("category");
		String imgname = request.getParameter("imgname");

		InputStream is = pt.getInputStream();
		FileOutputStream fos = new FileOutputStream(
				"C:\\Users\\HP\\eclipse-workspace\\Project\\src\\main\\webapp\\Product_Images\\" + imgName);
		byte[] bt = new byte[is.available()];
		is.read(bt);
		fos.write(bt);
		is.close();
		fos.close();

		Post ps = new Post(id, imgName, caption, email, category, imgname);
		PostDao dao = new PostDao();
		int i = dao.update(ps);
		if (i != 0) {
			response.sendRedirect("Welcome.jsp");
		}
	}
}