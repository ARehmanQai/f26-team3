package f2_Team3.Event.Crew.dto;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class ProviderReviewDTO {

    private Long id;
    private String customerName;
    private String serviceName;
    private Integer rating;
    private String comments;
    private String replyText;
    private LocalDateTime serviceTime;
    private String serviceLocation;

    public ProviderReviewDTO(
            Long id,
            String customerName,
            String serviceName,
            Integer rating,
            String comments,
            String replyText,
            LocalDateTime serviceTime,
            String serviceLocation) {
        this.id = id;
        this.customerName = customerName;
        this.serviceName = serviceName;
        this.rating = rating;
        this.comments = comments;
        this.replyText = replyText;
        this.serviceTime = serviceTime;
        this.serviceLocation = serviceLocation;
    }

    public Long getId() {
        return id;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getServiceName() {
        return serviceName;
    }

    public Integer getRating() {
        return rating;
    }

    public String getComments() {
        return comments;
    }

    public String getReplyText() {
        return replyText;
    }

    public LocalDateTime getServiceTime() {
        return serviceTime;
    }

    public String getServiceLocation() {
        return serviceLocation;
    }

    public boolean hasReply() {
        return replyText != null && !replyText.isBlank();
    }

    public String getServiceDateLabel() {
        return serviceTime == null
                ? "Date unavailable"
                : serviceTime.format(
                        DateTimeFormatter.ofPattern("MMMM d, yyyy"));
    }
}
