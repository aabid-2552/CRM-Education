<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" href="/css/style.css">
</head>

<body>

<div class="container">

    <!-- LEFT SIDE -->
    <div class="left-panel">
        <h1>Welcome Back!</h1>
        <p>Login with your personal details</p>
        <a href="/register"><button>SIGN UP</button></a>
    </div>

    <!-- RIGHT SIDE -->
    <div class="right-panel">
        <h2>Sign In</h2>

        <form action="/login" method="post">
            <input type="text" name="email" placeholder="Email">
            <input type="password" name="password" placeholder="Password">
            <button class="submit-btn">SIGN IN</button>
        </form>

    </div>

</div>

</body>
</html>