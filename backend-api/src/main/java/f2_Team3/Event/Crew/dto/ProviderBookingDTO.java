package f2_Team3.Event.Crew.dto;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class ProviderBookingDTO {

    private Long id;
    private String customerName;
    private String customerEmail;
    private String customerPhone;
    private String serviceName;
    private BigDecimal total;
    private String status;
    private String location;
    private String notes;
    private LocalDateTime startTime;
    private LocalDateTime endTime;

    public ProviderBookingDTO(
            Long id,
            String customerName,
            String customerEmail,
            String customerPhone,
            String serviceName,
            BigDecimal total,
            String status,
            String location,
            String notes,
            LocalDateTime startTime,
            LocalDateTime endTime) {
        this.id = id;
        this.customerName = customerName;
        this.customerEmail = customerEmail;
        this.customerPhone = customerPhone;
        this.serviceName = serviceName;
        this.total = total;
        this.status = status;
        this.location = location;
        this.notes = notes;
        this.startTime = startTime;
        this.endTime = endTime;
    }

    public Long getId() {
        return id;
    }

    public String getCustomerName() {
        return customerName;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public String getCustomerPhone() {
        return customerPhone;
    }

    public String getServiceName() {
        return serviceName;
    }

    public BigDecimal getTotal() {
        return total;
    }

    public String getStatus() {
        return status;
    }

    public String getLocation() {
        return location;
    }

    public String getNotes() {
        return notes;
    }

    public LocalDateTime getStartTime() {
        return startTime;
    }

    public LocalDateTime getEndTime() {
        return endTime;
    }

    public String getDateLabel() {
        return startTime == null
                ? "Date unavailable"
                : startTime.format(DateTimeFormatter.ofPattern("MMMM d, yyyy"));
    }

    public String getStartTimeLabel() {
        return startTime == null
                ? "Time unavailable"
                : startTime.format(DateTimeFormatter.ofPattern("h:mm a"));
    }

    public String getEndTimeLabel() {
        return endTime == null
                ? "Time unavailable"
                : endTime.format(DateTimeFormatter.ofPattern("h:mm a"));
    }
}
