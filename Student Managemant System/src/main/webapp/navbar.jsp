<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    String currentPage = request.getRequestURI();
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>

<style>
/* RESET */
* {
    box-sizing: border-box;
}

/* BODY */
body {
    margin: 0;
    font-family: 'Segoe UI', Tahoma, sans-serif;
    background: linear-gradient(135deg,#eef2f3,#dfe9f3);
}

/* NAVBAR */
.navbar {
    position: fixed;
    top: 0;
    width: 100%;
    height: 72px;
    padding: 0 40px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: rgba(20, 30, 48, 0.75);
    backdrop-filter: blur(14px);
    box-shadow: 0 8px 25px rgba(0,0,0,0.35);
    z-index: 1000;
}

/* LOGO */
.logo {
    display: flex;
    align-items: center;
    gap: 12px;
    color: #fff;
    font-size: 22px;
    font-weight: 700;
    letter-spacing: 1px;
}

.logo-icon {
    width: 46px;
    height: 46px;
    border-radius: 50%;
    background: linear-gradient(135deg,#1abc9c,#16a085);
    display: flex;
    align-items: center;
    justify-content: center;
    font-weight: 800;
    font-size: 22px;
    color: #141e30;
    box-shadow: 0 0 18px rgba(26,188,156,0.9);
}

/* NAV LINKS */
.nav-links {
    display: flex;
    gap: 10px;
}

.nav-links a {
    position: relative;
    padding: 10px 16px;
    color: #ecf0f1;
    text-decoration: none;
    font-size: 14px;
    border-radius: 8px;
    transition: all 0.35s ease;
}

/* HOVER EFFECT */
.nav-links a:hover {
    background: rgba(26,188,156,0.15);
    color: #1abc9c;
    transform: translateY(-2px);
}

/* ACTIVE LINK */
.nav-links a.active {
    background: linear-gradient(135deg,#1abc9c,#16a085);
    color: #141e30;
    font-weight: 600;
    box-shadow: 0 8px 20px rgba(26,188,156,0.6);
}

/* ACTIVE GLOW */
.nav-links a.active::after {
    content: "";
    position: absolute;
    inset: -3px;
    border-radius: 10px;
    border: 2px solid rgba(26,188,156,0.5);
    animation: pulse 1.8s infinite;
}

@keyframes pulse {
    0% { opacity: 0.4; }
    50% { opacity: 1; }
    100% { opacity: 0.4; }
}

/* PAGE SPACING BELOW NAV */
.page-content {
    padding-top: 100px;
}

/* RESPONSIVE */
@media(max-width: 900px) {
    .nav-links {
        gap: 4px;
    }

    .nav-links a {
        font-size: 13px;
        padding: 8px 12px;
    }
}
</style>

</head>
<body>

<div class="navbar">

    <!-- LOGO -->
    <div class="logo">
        <div class="logo-icon">SM</div>
        Student Manager
    </div>

    <!-- LINKS -->
    <div class="nav-links">
        <a href="index.jsp"
           class="<%= currentPage.contains("index.jsp") ? "active" : "" %>">
           Home
        </a>

        <a href="insert-form.jsp"
           class="<%= currentPage.contains("insert") ? "active" : "" %>">
           Insert
        </a>

        <a href="showStudents.jsp"
           class="<%= currentPage.contains("show") ? "active" : "" %>">
           Students
        </a>

        <a href="edit-form.jsp"
           class="<%= currentPage.contains("edit") ? "active" : "" %>">
           Edit
        </a>

        <a href="delete-form.jsp"
           class="<%= currentPage.contains("delete") ? "active" : "" %>">
           Delete
        </a>

        <a href="search-form.jsp"
           class="<%= currentPage.contains("search") ? "active" : "" %>">
           Search
        </a>
    </div>

</div>

</body>
</html>
