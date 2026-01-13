package EventManagement;

import java.sql.Timestamp;

public class EventManageModel {
	
    private int id;
    private String title, description, location, category, mediaImage, status;
    private java.sql.Timestamp eventDate;
    private double pricing;
    
	public EventManageModel(int id, String title, String description, String location, String category,
			String mediaImage, String status, Timestamp eventDate, double pricing) {
		super();
		this.id = id;
		this.title = title;
		this.description = description;
		this.location = location;
		this.category = category;
		this.mediaImage = mediaImage;
		this.status = status;
		this.eventDate = eventDate;
		this.pricing = pricing;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getTitle() {
		return title;
	}

	public void setTitle(String title) {
		this.title = title;
	}

	public String getDescription() {
		return description;
	}

	public void setDescription(String description) {
		this.description = description;
	}

	public String getLocation() {
		return location;
	}

	public void setLocation(String location) {
		this.location = location;
	}

	public String getCategory() {
		return category;
	}

	public void setCategory(String category) {
		this.category = category;
	}

	public String getMediaImage() {
		return mediaImage;
	}

	public void setMediaImage(String mediaImage) {
		this.mediaImage = mediaImage;
	}

	public String getStatus() {
		return status;
	}

	public void setStatus(String status) {
		this.status = status;
	}

	public java.sql.Timestamp getEventDate() {
		return eventDate;
	}

	public void setEventDate(java.sql.Timestamp eventDate) {
		this.eventDate = eventDate;
	}

	public double getPricing() {
		return pricing;
	}

	public void setPricing(double pricing) {
		this.pricing = pricing;
	}
	
	
}
