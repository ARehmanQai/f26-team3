package f2_Team3.Event.Crew.dto;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

public class ProviderAvailabilityDTO {

    private Long id;
    private String date;
    private String startTime;
    private String endTime;

    public ProviderAvailabilityDTO(Long id, LocalDateTime start, LocalDateTime end) {
        this.id = id;
        this.date = start.format(DateTimeFormatter.ofPattern("MMMM d, yyyy"));
        this.startTime = start.format(DateTimeFormatter.ofPattern("h:mm a"));
        this.endTime = end.format(DateTimeFormatter.ofPattern("h:mm a"));
    }

    public Long getId() {
        return id;
    }

    public String getDate() {
        return date;
    }

    public String getStartTime() {
        return startTime;
    }

    public String getEndTime() {
        return endTime;
    }
}
