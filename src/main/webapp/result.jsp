<%@ page import="java.sql.*" %>
<%
    Connection conn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/students_data", "root", "soniyabainsla723@");
    Statement st = conn.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM students");
%>
<!DOCTYPE html>
<html>
<head>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f2f5;
        display: flex;
        flex-direction: column;
        align-items: center;
        padding: 30px;
    }
    h2 {
        color: #2c3e50;
        font-size: 28px;
        margin-bottom: 20px;
    }
    table {
        border-collapse: collapse;
        width: 90%;
        background-color: white;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        border-radius: 10px;
        overflow: hidden;
    }
    th {
        background-color: #2c3e50;
        color: white;
        padding: 14px 18px;
        text-align: left;
    }
    td {
        padding: 12px 18px;
        border-bottom: 1px solid #e0e0e0;
        color: #333;
    }
    tr:nth-child(even) {
        background-color: #f9f9f9;
    }
    tr:hover {
        background-color: #eaf4ff;
    }
</style>
<title>Students Data</title></head>
<body>
    <h2>Students Table</h2>
    <table>
        <tr>
            <th>ID</th><th>Name</th><th>Surname</th>
            <th>PhoneNo</th><th>Email</th>
            <th>Location</th><th>Profession</th>
        </tr>
        <% while(rs.next()) { %>
        <tr>
            <td><%= rs.getInt("ID") %></td>
            <td><%= rs.getString("Name") %></td>
            <td><%= rs.getString("Surname") %></td>
            <td><%= rs.getString("PhoneNo") %></td>
            <td><%= rs.getString("Email") %></td>
            <td><%= rs.getString("Location") %></td>
            <td><%= rs.getString("Profession") %></td>
        </tr>
        <% } %>
    </table>
</body>
</html>