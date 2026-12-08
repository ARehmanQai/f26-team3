package f2_Team3.Event.Crew.mvc;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;

public class ProviderForm {

    @NotBlank
    private String name;

    @NotBlank
    @Email
    private String email;

    @NotBlank
    private String serviceArea;

    @NotBlank
    private String serviceType;

    @NotBlank
    private String phoneNumber;

    @NotBlank
    private String providerType;

    @NotBlank
    private String experience;

    private String password;

    public String getName() {
        return name;
    }

    public String getEmail() {
        return email;
    }

    public String getServiceArea() {
        return serviceArea;
    }

    public String getServiceType() {
        return serviceType;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public String getProviderType() {
        return providerType;
    }

    public String getExperience() {
        return experience;
    }

    public String getPassword() {
        return password;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setServiceArea(String serviceArea) {
        this.serviceArea = serviceArea;
    }

    public void setServiceType(String serviceType) {
        this.serviceType = serviceType;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public void setProviderType(String providerType) {
        this.providerType = providerType;
    }

    public void setExperience(String experience) {
        this.experience = experience;
    }

    public void setPassword(String password) {
        this.password = password;
    }
}
