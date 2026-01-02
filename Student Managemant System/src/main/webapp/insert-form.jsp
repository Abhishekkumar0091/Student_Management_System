<%@ include file="navbar.jsp" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert Student</title>

<style>
/* PAGE */
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background: linear-gradient(135deg,#74ebd5,#acb6e5);
    min-height: 100vh;
}

/* CONTAINER */
.page-container {
    padding-top: 120px;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* CARD */
.card {
    width: 420px;
    padding: 35px 40px;
    background: rgba(255,255,255,0.9);
    backdrop-filter: blur(10px);
    border-radius: 18px;
    box-shadow: 0 20px 45px rgba(0,0,0,0.3);
    animation: slideUp 0.7s ease;
}

/* TITLE */
.title h2 {
    text-align: center;
    margin-bottom: 30px;
    color: #243b55;
    letter-spacing: 1px;
}

/* FORM GROUP */
.form-group {
    position: relative;
    margin-bottom: 22px;
}

/* INPUT */
.form-group input {
    width: 100%;
    padding: 12px 14px;
    border-radius: 10px;
    border: 1.5px solid #ccc;
    font-size: 14px;
    background: transparent;
    transition: 0.3s;
}

/* FLOATING LABEL */
.form-group label {
    position: absolute;
    top: 50%;
    left: 14px;
    transform: translateY(-50%);
    color: #777;
    font-size: 13px;
    pointer-events: none;
    transition: 0.3s ease;
    background: white;
    padding: 0 6px;
}

/* ACTIVE */
.form-group input:focus,
.form-group input:valid {
    border-color: #1abc9c;
    box-shadow: 0 0 10px rgba(26,188,156,0.5);
}

.form-group input:focus + label,
.form-group input:valid + label {
    top: -8px;
    font-size: 12px;
    color: #1abc9c;
}

/* BUTTON */
.btn {
    width: 100%;
    padding: 12px;
    border: none;
    border-radius: 12px;
    background: linear-gradient(135deg,#1abc9c,#16a085);
    color: #fff;
    font-size: 15px;
    cursor: pointer;
    transition: 0.3s;
    letter-spacing: 1px;
}

.btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 25px rgba(26,188,156,0.6);
}

/* ANIMATION */
@keyframes slideUp {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>
</head>

<body>

<div class="page-container">

    <div class="card">

        <div class="title">
            <h2>Insert Student</h2>
        </div>

        <form action="save-record.jsp" method="post">

            <div class="form-group">
                <input type="text" name="sid" required>
                <label>Student ID</label>
            </div>

            <div class="form-group">
                <input type="text" name="name" required>
                <label>Student Name</label>
            </div>

            <div class="form-group">
                <input type="email" name="email" required>
                <label>Email Address</label>
            </div>

            <div class="form-group">
                <input type="number" name="age" required>
                <label>Age</label>
            </div>

            <button class="btn" type="submit">Save Student</button>

        </form>

    </div>

</div>

</body>
</html>
