package CrudOperation.Model;

public class Pintrest {
	String fullname;
	long contact;
	String email;
	String password;
	public Pintrest(String fullname, long contact, String email, String password) {
		super();
		this.fullname = fullname;
		this.contact = contact;
		this.email = email;
		this.password = password;
	}
	public String getFullname() {
		return fullname;
	}
	public void setFullname(String fullname) {
		this.fullname = fullname;
	}
	public long getContact() {
		return contact;
	}
	public void setContact(long contact) {
		this.contact = contact;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	
}
