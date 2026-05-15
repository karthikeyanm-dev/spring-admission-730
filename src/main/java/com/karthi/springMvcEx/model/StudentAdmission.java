package com.karthi.springMvcEx.model;


import lombok.*;



public class StudentAdmission {
    private String name;
    private String gender;
    private String age;
    private String number;
    private String email;
    private String parentName;
    private String emergencyContact;
    private String bloodGroup;
    private String location;

    private int sslcMarks;
    private int hscMarks;
    private String course;
    private String photoUrl;

    public StudentAdmission() {
    }

    @Override
    public String toString() {
        return "StudentAdmission{" +
                "name='" + name + '\'' +
                ", gender='" + gender + '\'' +
                ", age='" + age + '\'' +
                ", number='" + number + '\'' +
                ", email='" + email + '\'' +
                ", parentName='" + parentName + '\'' +
                ", emergencyContact='" + emergencyContact + '\'' +
                ", bloodGroup='" + bloodGroup + '\'' +
                ", location='" + location + '\'' +
                ", sslcMarks=" + sslcMarks +
                ", hscMarks=" + hscMarks +
                ", course='" + course + '\'' +
                ", photoUrl='" + photoUrl + '\'' +
                '}';
    }

    public StudentAdmission(String name, String gender, String age, String number, String email, String parentName, String emergencyContact, String bloodGroup, String location, int sslcMarks, int hscMarks, String course, String photoUrl) {
        this.name = name;
        this.gender = gender;
        this.age = age;
        this.number = number;
        this.email = email;
        this.parentName = parentName;
        this.emergencyContact = emergencyContact;
        this.bloodGroup = bloodGroup;
        this.location = location;
        this.sslcMarks = sslcMarks;
        this.hscMarks = hscMarks;
        this.course = course;
        this.photoUrl = photoUrl;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getGender() {
        return gender;
    }

    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getAge() {
        return age;
    }

    public void setAge(String age) {
        this.age = age;
    }

    public String getNumber() {
        return number;
    }

    public void setNumber(String number) {
        this.number = number;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getParentName() {
        return parentName;
    }

    public void setParentName(String parentName) {
        this.parentName = parentName;
    }

    public String getEmergencyContact() {
        return emergencyContact;
    }

    public void setEmergencyContact(String emergencyContact) {
        this.emergencyContact = emergencyContact;
    }

    public String getBloodGroup() {
        return bloodGroup;
    }

    public void setBloodGroup(String bloodGroup) {
        this.bloodGroup = bloodGroup;
    }

    public String getLocation() {
        return location;
    }

    public void setLocation(String location) {
        this.location = location;
    }

    public int getSslcMarks() {
        return sslcMarks;
    }

    public void setSslcMarks(int sslcMarks) {
        this.sslcMarks = sslcMarks;
    }

    public int getHscMarks() {
        return hscMarks;
    }

    public void setHscMarks(int hscMarks) {
        this.hscMarks = hscMarks;
    }

    public String getCourse() {
        return course;
    }

    public void setCourse(String course) {
        this.course = course;
    }

    public String getPhotoUrl() {
        return photoUrl;
    }

    public void setPhotoUrl(String photoUrl) {
        this.photoUrl = photoUrl;
    }
}
