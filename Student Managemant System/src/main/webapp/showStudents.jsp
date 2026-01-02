<%@ include file="navbar.jsp" %>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Show Students</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #acb6e5);
        min-height: 100vh;
    }

    .container {
        padding-top: 120px;
        display: flex;
        justify-content: center;
    }

    table {
        width: 70%;
        background: white;
        border-collapse: collapse;
        box-shadow: 0 10px 30px rgba(0,0,0,0.25);
        border-radius: 10px;
        overflow: hidden;
    }

    th {
        background: #243b55;
        color: white;
        padding: 12px;
        font-size: 16px;
    }

    td {
        padding: 10px;
        text-align: center;
        font-size: 15px;
        color: #2c3e50;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    tr:hover {
        background-color: #e0f7f1;
    }
</style>

</head>

<body>

<div class="container">

<%
    Class.forName("com.mysql.cj.jdbc.Driver");
    Connection cn = DriverManager.getConnection(
        "jdbc:mysql://localhost:3306/jsp2?createDatabaseIfNotExist=true",
        "root",
        "@Abhi1122"
    );

    Statement st = cn.createStatement();
    ResultSet rst = st.executeQuery("SELECT * FROM students");
%>

<table>
    <tr>
        <th>Student ID</th>
        <th>Student Name</th>
        <th>Email</th>
        <th>Age</th>
    </tr>

<%
    while (rst.next()) {
%>
    <tr>
        <td><%= rst.getString(1) %></td>
        <td><%= rst.getString(2) %></td>
        <td><%= rst.getString(3) %></td>
        <td><%= rst.getString(4) %></td>
    </tr>
<%
    }

    rst.close();
    st.close();
    cn.close();
%>

</table>

</div>

</body>
</html>
