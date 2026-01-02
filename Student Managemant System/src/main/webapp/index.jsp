<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Home | Student Management</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        background: linear-gradient(135deg, #74ebd5, #acb6e5);
        min-height: 100vh;
    }

    /* Main container */
    .home-container {
        padding-top: 120px; /* space for navbar */
        padding-left: 40px;
        padding-right: 40px;
    }

    /* Welcome section */
    .welcome {
        text-align: center;
        margin-bottom: 40px;
    }

    .welcome h1 {
        color: #2c3e50;
        font-size: 36px;
        margin-bottom: 10px;
    }

    .welcome p {
        color: #34495e;
        font-size: 18px;
    }

    /* Dashboard cards */
    .card-container {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 25px;
        max-width: 1000px;
        margin: auto;
    }

    .card {
        background: white;
        padding: 25px;
        border-radius: 12px;
        text-align: center;
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
        transition: 0.3s;
    }

    .card:hover {
        transform: translateY(-6px);
        box-shadow: 0 12px 30px rgba(0,0,0,0.3);
    }

    .card h3 {
        color: #2c3e50;
        margin-bottom: 10px;
    }

    .card p {
        color: #555;
        font-size: 14px;
        margin-bottom: 15px;
    }

    .card a {
        display: inline-block;
        padding: 8px 16px;
        background: linear-gradient(90deg, #1abc9c, #16a085);
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-size: 14px;
        transition: 0.3s;
    }

    .card a:hover {
        background: linear-gradient(90deg, #16a085, #1abc9c);
    }
</style>

</head>

<body>

<div class="home-container">

    <!-- Welcome Section -->
    <div class="welcome">
        <h1>Welcome to Student Management System</h1>
        <p>Manage student records easily and efficiently</p>
    </div>

</div>

</body>
</html>
