package EventplanningSystem;

public class Eventmodel {
	
	private int id;
	private String fullname;
	private int contact_number;
	private String email;
	private String message;
	
	public Eventmodel(int id, String fullname, int contact_number, String email, String message) {
		this.id = id;
		this.fullname = fullname;
		this.contact_number = contact_number;
		this.email = email;
		this.message = message;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getFullname() {
		return fullname;
	}

	public void setFullname(String fullname) {
		this.fullname = fullname;
	}

	public int getContact_number() {
		return contact_number;
	}

	public void setContact_number(int contact_number) {
		this.contact_number = contact_number;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getMessage() {
		return message;
	}

	public void setMessage(String message) {
		this.message = message;
	}
}
