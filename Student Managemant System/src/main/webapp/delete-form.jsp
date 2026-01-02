<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>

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
        align-items: center;
    }

    .card {
        background: white;
        padding: 30px 40px;
        width: 420px;
        border-radius: 12px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.25);
    }

    .title {
        text-align: center;
        margin-bottom: 20px;
    }

    .title h2 {
        margin: 0;
        color: #2c3e50;
    }

    table {
        width: 100%;
        border-spacing: 12px;
    }

    td {
        font-size: 15px;
        color: #2c3e50;
    }

    input {
        width: 100%;
        padding: 10px;
        border-radius: 6px;
        border: 1px solid #ccc;
        font-size: 14px;
        transition: 0.3s;
    }

    input:focus {
        outline: none;
        border-color: #e74c3c;
        box-shadow: 0 0 8px rgba(231, 76, 60, 0.6);
    }

    button {
        background: linear-gradient(90deg, #e74c3c, #c0392b);
        color: white;
        border: none;
        padding: 10px 22px;
        border-radius: 6px;
        font-size: 15px;
        cursor: pointer;
        transition: 0.3s;
    }

    button:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 12px rgba(0,0,0,0.25);
    }
</style>

</head>

<body>

<div class="container">

    <div class="card">

        <div class="title">
            <h2>Delete Student</h2>
        </div>

        <form action="delete-confirm.jsp" method="post">
            <table>
                <tr>
                    <td>Enter Student ID</td>
                    <td><input type="text" name="sid" required></td>
                </tr>
                <tr>
                    <td colspan="2" align="right">
                        <button type="submit">Delete Record</button>
                    </td>
                </tr>
            </table>
        </form>

    </div>

</div>

</body>
</html>
