package com.mycompany.cvform.model;

public class CV {
    private String photoPath;
    private String name;
    private String email;
    private String phone;
    private String education;
    private String skills;
    private String summary;
    private String experience;

    // Default Constructor
    public CV() {
    }
    
    //getters
    public String getPhotoPath() {
        return photoPath;
    }

    public String getName() {
        return name;
    }

    public String getEmail() {
        return email;
    }

    public String getPhone() {
        return phone;
    }

    public String getEducation() {
        return education;
    }

    public String getSkills() {
        return skills;
    }

    public String getSummary() {
        return summary;
    }

    public String getExperience() {
        return experience;
    }
    
    //setters
    public void setPhotoPath(String photoPath) {
        this.photoPath = photoPath;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public void setEducation(String education) {
        this.education = education;
    }

    public void setSkills(String skills) {
        this.skills = skills;
    }

    public void setSummary(String summary) {
        this.summary = summary;
    }

    public void setExperience(String experience) {
        this.experience = experience;
    }
}