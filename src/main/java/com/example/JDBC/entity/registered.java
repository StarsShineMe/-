package com.example.JDBC.entity;

public class registered {
    private int id;
    private String name;
    private int age;
    private String department;
    private String doctor;
    private String phone;
    private String appointment_time;
    private float fee;
    public registered(int id,String name, int age, String department
            , String doctor, String phone, String appointment_time, float fee) {
        this.id = id;
        this.name = name;
        this.age = age;
        this.department = department;
        this.doctor = doctor;
        this.phone = phone;
        this.appointment_time = appointment_time;
        this.fee = fee;
    }
    public void setUsername(String name) {this.name = name;}
    public void setName(String name) {this.name = name;}
    public void setAge(int age) {this.age = age;}
    public void setDepartment(String department) {this.department = department;}
    public void setDoctor(String doctor) {this.doctor = doctor;}
    public void setPhone(String phone) {this.phone = phone;}
    public void setAppointment_time(String appointment_time) {this.appointment_time = appointment_time;}
    public void setFee(float fee) {this.fee = fee;}
    public int getId() {return id;}
    public String getName() {return name;}
    public int getAge() {return age;}
    public String getDepartment() {return department;}
    public String getDoctor() {return doctor;}
    public String getPhone() {return phone;}
    public String getAppointment_time() {return appointment_time;}
    public float getFee() {return fee;}
}
