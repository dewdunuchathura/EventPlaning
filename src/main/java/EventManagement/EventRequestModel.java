package EventManagement;

public class EventRequestModel {
	
	 private int id;
    private String name;
    private String email;
    private String mobile;
    private String eventDetails;
    private int participantCount;
    private String status;
    private double totalPrice;
    
	public EventRequestModel(int id, String name, String email, String mobile, String eventDetails, int participantCount, String status, double totalPrice) {
		super();
		this.id = id;
		this.name = name;
		this.email = email;
		this.mobile = mobile; 
		this.eventDetails = eventDetails;
		this.participantCount = participantCount;
		this.status = status;
		this.totalPrice = totalPrice;
	}

	
	public int getId() {
		return id;
	}


	public void setId(int id) {
		this.id = id;
	}


	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getMobile() {
		return mobile;
	}

	public void setMobile(String mobile) {
		this.mobile = mobile;
	}

	public String getEventDetails() {
		return eventDetails;
	}

	public void setEventDetails(String eventDetails) {
		this.eventDetails = eventDetails;
	}

	public int getParticipantCount() {
		return participantCount;
	}

	public void setParticipantCount(int participantCount) {
		this.participantCount = participantCount;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public double getTotalPrice() {
		return totalPrice;
	}

	public void setTotalPrice(double totalPrice) {
		this.totalPrice = totalPrice;
	}
	
	

}
