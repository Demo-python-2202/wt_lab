package com.example.servlet;

public class Employee {
    private int id;
    private String name;
    private String email;

    public Employee(int id, String name, String email) {
        this.id = id;
        this.name = name;
        this.email = email;
    }

    // Getters and Setters (omitted for brevity, but needed in a full project)
    public int getId() { return id; }
    public String getName() { return name; }
    public String getEmail() { return email; }
    // ... other methods
}
