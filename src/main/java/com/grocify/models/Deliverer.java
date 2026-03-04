package com.grocify.models;

public class Deliverer {
    private int id;
    private String fullName;
    private String dateOfBirth;
    private String gender;
    private String nic;
    private String contactNumber;
    private String email;
    private String address;

    private String licenseNumber;
    private String licenseExpiry;
    private String licenseCategory;

    private boolean ownsVehicle;
    private String vehicleType;
    private String vehicleRegistration;

    private boolean hasExperience;
    private int yearsExperience;

    private String workingDays;  // store as comma separated e.g. Mon,Tue,Wed
    private String preferredHours;
    private boolean willingOnHolidays;

    private String medicalConditions;

    private String emergencyContactName;
    private String emergencyContactRelationship;
    private String emergencyContactPhone;

    private String username;
    private String password;

    private String activeStatus;  // "pending", "accepted", "declined"
    private int deliveryCount;  // count of deliveries completed
    private String suspensionStatus;  // "active" or "suspended"

    
    public Deliverer() {
        // Default constructor
    }


    // Constructor for signup (without activeStatus and deliveryCount)
    public Deliverer(String fullName, String dateOfBirth, String gender, String nic,
                     String contactNumber, String email, String address, String licenseNumber,
                     String licenseExpiry, String licenseCategory, boolean ownsVehicle,
                     String vehicleType, String vehicleRegistration, boolean hasExperience,
                     int yearsExperience, String workingDays, String preferredHours,
                     boolean willingOnHolidays, String medicalConditions, String emergencyContactName,
                     String emergencyContactRelationship, String emergencyContactPhone,
                     String username, String password) {
        this.fullName = fullName;
        this.dateOfBirth = dateOfBirth;
        this.gender = gender;
        this.nic = nic;
        this.contactNumber = contactNumber;
        this.email = email;
        this.address = address;
        this.licenseNumber = licenseNumber;
        this.licenseExpiry = licenseExpiry;
        this.licenseCategory = licenseCategory;
        this.ownsVehicle = ownsVehicle;
        this.vehicleType = vehicleType;
        this.vehicleRegistration = vehicleRegistration;
        this.hasExperience = hasExperience;
        this.yearsExperience = yearsExperience;
        this.workingDays = workingDays;
        this.preferredHours = preferredHours;
        this.willingOnHolidays = willingOnHolidays;
        this.medicalConditions = medicalConditions;
        this.emergencyContactName = emergencyContactName;
        this.emergencyContactRelationship = emergencyContactRelationship;
        this.emergencyContactPhone = emergencyContactPhone;
        this.username = username;
        this.password = password;
        this.activeStatus = "pending"; // default on registration
        this.deliveryCount = 0; // default 0
    }

    // Constructor for DAO (all fields including activeStatus and deliveryCount)
    public Deliverer(String fullName, String dateOfBirth, String gender, String nic,
                     String contactNumber, String email, String address, String licenseNumber,
                     String licenseExpiry, String licenseCategory, boolean ownsVehicle,
                     String vehicleType, String vehicleRegistration, boolean hasExperience,
                     int yearsExperience, String workingDays, String preferredHours,
                     boolean willingOnHolidays, String medicalConditions, String emergencyContactName,
                     String emergencyContactRelationship, String emergencyContactPhone,
                     String username, String password, String activeStatus, int deliveryCount) {
        this.fullName = fullName;
        this.dateOfBirth = dateOfBirth;
        this.gender = gender;
        this.nic = nic;
        this.contactNumber = contactNumber;
        this.email = email;
        this.address = address;
        this.licenseNumber = licenseNumber;
        this.licenseExpiry = licenseExpiry;
        this.licenseCategory = licenseCategory;
        this.ownsVehicle = ownsVehicle;
        this.vehicleType = vehicleType;
        this.vehicleRegistration = vehicleRegistration;
        this.hasExperience = hasExperience;
        this.yearsExperience = yearsExperience;
        this.workingDays = workingDays;
        this.preferredHours = preferredHours;
        this.willingOnHolidays = willingOnHolidays;
        this.medicalConditions = medicalConditions;
        this.emergencyContactName = emergencyContactName;
        this.emergencyContactRelationship = emergencyContactRelationship;
        this.emergencyContactPhone = emergencyContactPhone;
        this.username = username;
        this.password = password;
        this.activeStatus = activeStatus;
        this.deliveryCount = deliveryCount;
    }

    // Getters and setters

 
    public int getId() { return id; }
	public void setId(int id) { this.id = id; }
	
	public String getFullName() { return fullName; }
	public void setFullName(String fullName) { this.fullName = fullName; }

    public String getDateOfBirth() { return dateOfBirth; }
    public void setDateOfBirth(String dateOfBirth) { this.dateOfBirth = dateOfBirth; }

    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public String getNic() { return nic; }
    public void setNic(String nic) { this.nic = nic; }

    public String getContactNumber() { return contactNumber; }
    public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getLicenseNumber() { return licenseNumber; }
    public void setLicenseNumber(String licenseNumber) { this.licenseNumber = licenseNumber; }

    public String getLicenseExpiry() { return licenseExpiry; }
    public void setLicenseExpiry(String licenseExpiry) { this.licenseExpiry = licenseExpiry; }

    public String getLicenseCategory() { return licenseCategory; }
    public void setLicenseCategory(String licenseCategory) { this.licenseCategory = licenseCategory; }

    public boolean isOwnsVehicle() { return ownsVehicle; }
    public void setOwnsVehicle(boolean ownsVehicle) { this.ownsVehicle = ownsVehicle; }

    public String getVehicleType() { return vehicleType; }
    public void setVehicleType(String vehicleType) { this.vehicleType = vehicleType; }

    public String getVehicleRegistration() { return vehicleRegistration; }
    public void setVehicleRegistration(String vehicleRegistration) { this.vehicleRegistration = vehicleRegistration; }

    public boolean isHasExperience() { return hasExperience; }
    public void setHasExperience(boolean hasExperience) { this.hasExperience = hasExperience; }

    public int getYearsExperience() { return yearsExperience; }
    public void setYearsExperience(int yearsExperience) { this.yearsExperience = yearsExperience; }

    public String getWorkingDays() { return workingDays; }
    public void setWorkingDays(String workingDays) { this.workingDays = workingDays; }

    public String getPreferredHours() { return preferredHours; }
    public void setPreferredHours(String preferredHours) { this.preferredHours = preferredHours; }

    public boolean isWillingOnHolidays() { return willingOnHolidays; }
    public void setWillingOnHolidays(boolean willingOnHolidays) { this.willingOnHolidays = willingOnHolidays; }

    public String getMedicalConditions() { return medicalConditions; }
    public void setMedicalConditions(String medicalConditions) { this.medicalConditions = medicalConditions; }

    public String getEmergencyContactName() { return emergencyContactName; }
    public void setEmergencyContactName(String emergencyContactName) { this.emergencyContactName = emergencyContactName; }

    public String getEmergencyContactRelationship() { return emergencyContactRelationship; }
    public void setEmergencyContactRelationship(String emergencyContactRelationship) { this.emergencyContactRelationship = emergencyContactRelationship; }

    public String getEmergencyContactPhone() { return emergencyContactPhone; }
    public void setEmergencyContactPhone(String emergencyContactPhone) { this.emergencyContactPhone = emergencyContactPhone; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getActiveStatus() { return activeStatus; }
    public void setActiveStatus(String activeStatus) { this.activeStatus = activeStatus; }

    public int getDeliveryCount() { return deliveryCount; }
    public void setDeliveryCount(int deliveryCount) { this.deliveryCount = deliveryCount; }
    
    public String getSuspensionStatus() { return suspensionStatus; }
    public void setSuspensionStatus(String suspensionStatus) { this.suspensionStatus = suspensionStatus; }

}
