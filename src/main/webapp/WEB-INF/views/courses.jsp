<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Courses</title>
    <link rel="stylesheet" href="/css/style.css">

    <style>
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

        .courses-container {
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

        .price {
            font-size: 18px;
            color: #43e97b;
            font-weight: bold;
        }

        .buy-btn {
            margin-top: 10px;
            padding: 10px 20px;
            background: linear-gradient(135deg, #4facfe, #43e97b);
            color: white;
            border: none;
            border-radius: 20px;
            cursor: pointer;
        }

        .buy-btn:hover {
            opacity: 0.9;
        }

        body {
            background: linear-gradient(to right, #667eea, #764ba2);
        }
    </style>

</head>

<body>

<div class="top-bar">
    📚 Courses
    <a href="/dashboard">Dashboard</a>
</div>

<div class="courses-container">

    <h2 style="color:white;">Available Courses</h2>

    <c:forEach var="c" items="${courses}">
        <div class="course-card">
            <h3>${c.name}</h3>
            <p>${c.description}</p>
            <p class="price">₹ ${c.price}</p>

            <form action="/pay" method="post">
                <input type="hidden" name="studentId" value="${studentId}"/>                <input type="hidden" name="courseId" value="${c.id}"/>
                <input type="hidden" name="amount" value="${c.price}"/>
                <button class="buy-btn">Buy Now</button>
            </form>
        </div>
    </c:forEach>

</div>

</body>
</html>