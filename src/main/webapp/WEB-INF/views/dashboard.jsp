<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="/css/style.css">

    <style>
        .dash-container {
            width: 900px;
            margin: 60px auto;
            background: white;
            border-radius: 12px;
            display: flex;
            box-shadow: 0 10px 25px rgba(0,0,0,0.2);
            overflow: hidden;
        }

        .dash-left {
            width: 40%;
            background: linear-gradient(135deg, #4facfe, #43e97b);
            color: white;
            padding: 40px;
            text-align: center;
        }

        .dash-left h1 {
            margin-bottom: 10px;
        }

        .dash-right {
            width: 60%;
            padding: 40px;
        }

        .card {
            background: #f5f5f5;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 20px;
        }

        .btn {
            padding: 10px 20px;
            background: #43e97b;
            color: white;
            border: none;
            border-radius: 20px;
            cursor: pointer;
            margin-top: 10px;
        }

        .btn:hover {
            background: #38d39f;
        }

        .logout {
            background: #ff4d4d;
        }

        .logout:hover {
            background: #e60000;
        }
    </style>

</head>

<body>

<div class="dash-container">

    <!-- LEFT SIDE -->
    <div class="dash-left">
        <h1>Welcome</h1>
        <h2>${student.name}</h2>
        <p>Manage your courses and profile here</p>
    </div>

    <!-- RIGHT SIDE -->
    <div class="dash-right">

        <div class="card">
            <h3>Your Info</h3>
            <p><b>Name:</b> ${student.name}</p>
            <p><b>Email:</b> ${student.email}</p>
        </div>

        <div class="card">
            <h3>Actions</h3>
            <a href="/courses?studentId=${student.id}">
                <button class="btn">View Courses</button>
            </a>
            <br>
            <a href="/">
                <button class="btn logout">Logout</button>
            </a>


            <a href="/my-courses?studentId=${student.id}">
                <button class="btn">My Courses</button>
            </a>
        </div>

    </div>

</div>

</body>
</html>