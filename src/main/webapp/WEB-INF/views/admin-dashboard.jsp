<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', sans-serif;
            background: #f4f6f9;
        }

        /* SIDEBAR */
        .sidebar {
            width: 220px;
            height: 100vh;
            background: #1f2937;
            color: white;
            position: fixed;
            padding: 20px;
        }

        .sidebar h2 {
            margin-bottom: 30px;
        }

        .sidebar a {
            display: block;
            color: #ccc;
            text-decoration: none;
            margin: 15px 0;
        }

        .sidebar a:hover {
            color: white;
        }

        /* MAIN CONTENT */
        .main {
            margin-left: 240px;
            padding: 20px;
        }

        .topbar {
            display: flex;
            justify-content: space-between;
            margin-bottom: 20px;
        }

        .card {
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            box-shadow: 0 5px 10px rgba(0,0,0,0.1);
        }

        input {
            padding: 8px;
            margin: 5px;
        }

        button {
            padding: 8px 15px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        button:hover {
            background: #1d4ed8;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        table th, table td {
            padding: 10px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        table th {
            background: #f9fafb;
        }

        .delete-btn {
            background: red;
        }

        .delete-btn:hover {
            background: darkred;
        }
    </style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">
    <h2>Admin</h2>
    <a href="#">Dashboard</a>
    <a href="#">Courses</a>
    <a href="#">Students</a>
</div>

<!-- MAIN -->
<div class="main">

    <div class="topbar">
        <h2>Admin Dashboard</h2>
        <a href="/"><button>Logout</button></a>
    </div>

    <!-- ADD COURSE -->
    <div class="card">
        <h3>Add Course</h3>
        <form action="/admin/add-course" method="post">
            <input type="text" name="name" placeholder="Course Name"/>
            <input type="text" name="price" placeholder="Price"/>
            <input type="text" name="description" placeholder="Description"/>
            <button>Add</button>
        </form>
    </div>

    <!-- COURSE TABLE -->
    <div class="card">
        <h3>All Courses</h3>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Price</th>
                <th>Action</th>
            </tr>

            <c:forEach var="c" items="${courses}">
                <tr>
                    <td>${c.id}</td>
                    <td>${c.name}</td>
                    <td>₹${c.price}</td>
                    <td>
                        <a href="/admin/delete-course/${c.id}">
                            <button class="delete-btn">Delete</button>
                        </a>
                    </td>
                </tr>
            </c:forEach>

        </table>
    </div>

    <!-- STUDENTS TABLE -->
    <div class="card">
        <h3>All Students</h3>

        <table>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Email</th>
            </tr>

            <c:forEach var="s" items="${students}">
                <tr>
                    <td>${s.id}</td>
                    <td>${s.name}</td>
                    <td>${s.email}</td>
                </tr>
            </c:forEach>

        </table>
    </div>

</div>

</body>
</html>