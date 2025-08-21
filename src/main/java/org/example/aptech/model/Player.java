package org.example.aptech.model;

public class Player {
    private int id;
    private String name;
    private String fullName;
    private String age;

    public Player() {
    }

    public Player(int id, String name, String fullName, String age) {
        this.id = id;
        this.name = name;
        this.fullName = fullName;
        this.age = age;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getAge() {
        return age;
    }

    public void setAge(String age) {
        this.age = age;
    }
}