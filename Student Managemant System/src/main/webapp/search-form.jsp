<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #acb6e5);
        min-height: 100vh;
    }

    .container {
        padding-top: 120px;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .card {
        background: #fff;
        padding: 30px 40px;
        width: 420px;
        border-radius: 14px;
        box-shadow: 0 12px 30px rgba(0,0,0,0.25);
        text-align: center;
        animation: fadeIn 0.7s ease;
    }

    h2 {
        margin-bottom: 20px;
        color: #2c3e50;
    }

    input[type="text"] {
        width: 100%;
        padding: 12px;
        margin-top: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        font-size: 15px;
        outline: none;
        transition: 0.3s;
    }

    input[type="text"]:focus {
        border-color: #1abc9c;
        box-shadow: 0 0 8px rgba(26,188,156,0.4);
    }

    button {
        margin-top: 20px;
        padding: 12px 25px;
        width: 100%;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        cursor: pointer;
        background: linear-gradient(90deg, #1abc9c, #16a085);
        color: white;
        transition: 0.3s;
    }

    button:hover {
        background: linear-gradient(90deg, #16a085, #1abc9c);
        transform: translateY(-2px);
        box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>
</head>

<body>

<div class="container">
    <div class="card">
        <h2>🔍 Search Student</h2>

        <form action="search-record.jsp" method="get">
            <input type="text" name="sid" placeholder="Enter Student ID" required>
            <button>Search Record</button>
        </form>
    </div>
</div>

</body>
</html>
