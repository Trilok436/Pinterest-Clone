package CrudOperation.Model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;



public class PintrestDao {
	private final String DRIVER = "com.mysql.cj.jdbc.Driver";
	private final String URL = "jdbc:mysql://localhost:3306/college";
	private final String USERNAME = "root";
	private final String PASSWORD = "Root";

	public Connection getConnection() {
		Connection con = null;
		try {
			Class.forName(DRIVER);
			con = DriverManager.getConnection(URL, USERNAME, PASSWORD);
		} catch (ClassNotFoundException | SQLException e) {
			e.printStackTrace();
		}
		return con;
	}

	public int insert(Pintrest u) {
		int i = 0;
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("insert into pintrest(name, email, password, contact) values(?, ?, ?, ?)");
			pst.setString(1, u.getFullname());
			pst.setString(2, u.getEmail());
			pst.setString(3, u.getPassword());
			pst.setLong(4, u.getContact());
			i = pst.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return i;
	}
	public Pintrest getInfo(String email) {
		Pintrest us = null;
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("select * from pintrest where email = ?");
			pst.setString(1, email);
			ResultSet rs = pst.executeQuery();
			if (rs.next()) {
				us = new Pintrest(rs.getString("name"), Long.parseLong(rs.getString("contact")), rs.getString("email"), rs.getString("password"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return us;
	}
	
	public int update(String email, String hashpass) {
		int i = 0;
		try {
			Connection con = getConnection();
			PreparedStatement pst = con.prepareStatement("update Pintrest set password = ? where email = ?");
			pst.setString(1,hashpass );
			pst.setString(2, email);
			i = pst.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return i;
	}
	
}
