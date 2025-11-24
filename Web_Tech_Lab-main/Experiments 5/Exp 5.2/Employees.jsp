<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.example.servlet.Employee" %>
<!DOCTYPE html>
<html>
<head>
    <title>Employee List</title>
    <style>
        table, th, td { border: 1px solid black; border-collapse: collapse; padding: 8px; }
    </style>
</head>
<body>
    <h1>Employee List</h1>
    <% 
        // Retrieve the employee list from the request attribute set by the servlet
        List<Employee> employeeList = (List<Employee>) request.getAttribute("employees");
        
        if (employeeList == null || employeeList.isEmpty()) {
            out.println("<p>No employees found.</p>");
        } else {
    %>
    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
            </tr>
        </thead>
        <tbody>
            <% 
                // Iterate through the list and display each employee
                for (Employee employee : employeeList) {
            %>
            <tr>
                <td><%= employee.getId() %></td>
                <td><%= employee.getName() %></td>
                <td><%= employee.getEmail() %></td>
            </tr>
            <% 
                }
            %>
        </tbody>
    </table>
    <% 
        } 
    %>
</body>
</html>
