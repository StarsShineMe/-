package com.example.JDBC.entity;

public class user {
    private String id;
    private String username;
    private String password;
    public user(String username, String password){
        this.username = username;
        this.password = password;
    }

    public void setUsername(String username) {
        this.username = username;
    }
    public void setPassword(String password) {
        this.password = password;
    }
    public String getUsername() {return username;}
    public String getPassword() {return password;}
    public String getId() {return id;}
}
