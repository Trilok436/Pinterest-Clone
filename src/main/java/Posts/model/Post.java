package Posts.model;

public class Post {
	int id;
	String imgurl;
	String caption;
	String email;
	String category;
	String imgname;
	public Post(int id, String imgurl, String caption, String email, String category, String imgname) {
		super();
		this.id = id;
		this.imgurl = imgurl;
		this.caption = caption;
		this.email = email;
		this.category = category;
		this.imgname = imgname;
	}
	public Post(String imgurl, String caption, String email, String category, String imgname) {
		super();
		this.imgurl = imgurl;
		this.caption = caption;
		this.email = email;
		this.category = category;
		this.imgname = imgname;
	}
	public int getId() {
		return id;
	}
	public void setId(int id) {
		this.id = id;
	}
	public String getImgurl() {
		return imgurl;
	}
	public void setImgurl(String imgurl) {
		this.imgurl = imgurl;
	}
	public String getCaption() {
		return caption;
	}
	public void setCaption(String caption) {
		this.caption = caption;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public String getCategory() {
		return category;
	}
	public void setCategory(String category) {
		this.category = category;
	}
	public String getImgname() {
		return imgname;
	}
	public void setImgname(String imgname) {
		this.imgname = imgname;
	}
	
	
}
