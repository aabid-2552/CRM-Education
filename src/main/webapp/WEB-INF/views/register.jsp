<!DOCTYPE html>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" href="/css/style.css">
</head>

<body>

<div class="container">

    <!-- LEFT SIDE -->
    <div class="left-panel">
        <h1>Hello Friend!</h1>
        <p>Enter your details and start journey</p>
        <a href="/"><button>SIGN IN</button></a>
    </div>

    <!-- RIGHT SIDE -->
    <div class="right-panel">
        <h2>Create Account</h2>

        <form action="/register" method="post">
            <input name="name" placeholder="Name">
            <input name="email" placeholder="Email">
            <input name="password" placeholder="Password">
            <input name="phone" placeholder="Phone">
            <button class="submit-btn">SIGN UP</button>
        </form>

    </div>

</div>

</body>
</html>