<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>

<style>
    body {
        margin: 0;
        font-family: 'Segoe UI', Tahoma, sans-serif;
        background: linear-gradient(135deg,#74ebd5,#acb6e5);
        min-height: 100vh;
    }

    .container {
        padding-top: 120px;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .card {
        background: white;
        padding: 35px;
        width: 420px;
        border-radius: 14px;
        box-shadow: 0 12px 30px rgba(0,0,0,0.25);
        animation: fadeIn 0.6s ease;
    }

    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #2c3e50;
    }

    label {
        font-weight: 600;
        color: #34495e;
    }

    input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-top: 8px;
        margin-bottom: 20px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 15px;
    }

    button {
        width: 100%;
        padding: 10px;
        background: linear-gradient(90deg,#1abc9c,#16a085);
        border: none;
        border-radius: 8px;
        color: white;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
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
        <h2>Get Student Record</h2>

        <form action="edit-record.jsp" method="get">
            <label>Enter Student ID</label>
            <input type="text" name="sid" placeholder="e.g. 101" required>

            <button>Get Record</button>
        </form>
    </div>
</div>

</body>
</html>
