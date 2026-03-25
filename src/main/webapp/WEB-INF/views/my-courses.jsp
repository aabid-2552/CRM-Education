<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <title>My Courses</title>
    <link rel="stylesheet" href="/css/style.css">

    <style>
        body {
            background: linear-gradient(to right, #667eea, #764ba2);
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        .top-bar {
            background: #333;
            color: white;
            padding: 15px;
            text-align: center;
        }

        .top-bar a {
            color: white;
            margin-left: 20px;
            text-decoration: none;
        }

        .container {
            width: 90%;
            margin: 40px auto;
            text-align: center;
        }

        .course-card {
            display: inline-block;
            width: 260px;
            background: white;
            margin: 15px;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
            vertical-align: top;
            transition: transform 0.3s;
        }

        .course-card:hover {
            transform: scale(1.05);
        }

        .course-card h3 {
            margin-bottom: 10px;
        }

        .course-card p {
            color: #555;
        }

        .empty {
            color: white;
            font-size: 18px;
            margin-top: 50px;
        }
    </style>

</head>

<body>

<div class="top-bar">
    🎓 My Courses
    <a href="/dashboard">Dashboard</a>
</div>

<div class="container">

    <h2 style="color:white;">My Purchased Courses</h2>

    <!-- Agar courses nahi hai -->
    <c:if test="${empty courses}">
        <p class="empty">No courses purchased yet 😅</p>
    </c:if>

    <!-- Courses list -->
    <c:forEach var="c" items="${courses}">
        <div class="course-card">
            <h3>${c.name}</h3>
            <p>${c.description}</p>
        </div>
    </c:forEach>

</div>

</body>
</html>