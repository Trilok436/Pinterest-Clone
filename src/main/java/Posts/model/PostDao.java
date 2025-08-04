package Posts.model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;



public class PostDao {
	private final String DRIVER = "com.mysql.cj.jdbc.Driver";
	private final String URL = "jdbc:mysql://localhost:3306/college";
	private final String USERNAME ="root";
	private final String PASSWORD = "Root";
	public Connection getConnection() {
		Connection con = null;
		try {
			Class.forName(DRIVER);
			con = DriverManager.getConnection(URL, USERNAME, PASSWORD);
		} catch (ClassNotFoundException |SQLException e) {
			e.printStackTrace();
		}
		return con;
	}
	
//	For create new post
	public int insert(Post a) {
		int i = 0;
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("insert into posts(img_url, caption, email, category, img_name) values(?, ?, ?, ?, ?)");
			pst.setString(1, a.getImgurl());
			pst.setString(2, a.getCaption());
			pst.setString(3, a.getEmail());
			pst.setString(4, a.getCategory());
			pst.setString(5, a.getImgname());
			i = pst.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return i;
	}
	
	
//	For updating your posts
	public int update(Post a) {
		int i = 0;
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("update Post set img_url = ?, caption = ?, email = ?, category = ?, img_name = ? where id=?");
			pst.setString(1, a.getImgurl());
			pst.setString(2, a.getCaption());
			pst.setString(3, a.getEmail());
			pst.setString(4, a.getCategory());
			pst.setString(5, a.getImgname());
			pst.setInt(6, a.getId());
			i = pst.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return i;
	}
	
//	show posts in welcome page
	public ArrayList<Post> show() { 
		ArrayList<Post> al = new ArrayList<>();
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("select * from posts");
			ResultSet rs = pst.executeQuery();
			while(rs.next()) {
				al.add(new Post(rs.getInt("id"), rs.getString("img_url"), rs.getString("caption"), rs.getString("email"), rs.getString("category"), rs.getString("img_name")));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return al;
	}
	
// detail operation held here
	public Post detail(int id) { 
		Post al = null;
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("select * from posts where id = ?");
			pst.setInt(1, id);
			ResultSet rs = pst.executeQuery();
			while(rs.next()) {
				al = new Post(rs.getInt("id"), rs.getString("img_url"), rs.getString("caption"), rs.getString("email"), rs.getString("category"), rs.getString("img_name"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return al;
	}
	
	public ArrayList<Post> detailemail(String email) { 
		ArrayList<Post> ps = new ArrayList<Post>();
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("select * from posts where email = ?");
			pst.setString(1, email);
			ResultSet rs = pst.executeQuery();
			while(rs.next()) {
				ps.add(new Post(rs.getInt("id"), rs.getString("img_url"), rs.getString("caption"), rs.getString("email"), rs.getString("category"), rs.getString("img_name")));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return ps;
	}
//  deleting the post
	public int delete(int id) {
		int i = 0;
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("delete from posts where id = ?");
			pst.setInt(1, id);
			i = pst.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return i;
	}
	
//	 search query
	public ArrayList<Post> searchby(String xyz){
		ArrayList<Post> al = new ArrayList<Post>();
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("select * from posts where category = ? OR email = ? OR img_name = ?");
			pst.setString(1, xyz);
			pst.setString(2, xyz);
			pst.setString(3, xyz);
			ResultSet rs = pst.executeQuery();
			while(rs.next()) {
				al.add(new Post (rs.getInt("id"), rs.getString("img_url"), rs.getString("caption"), rs.getString("email"), rs.getString("category"), rs.getString("img_name")));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		
		return al;
	}
}
