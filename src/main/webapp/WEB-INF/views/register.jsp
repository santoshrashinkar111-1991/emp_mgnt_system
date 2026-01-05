<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
    }

    .form-box {
        width: 300px;
        margin: 80px auto;
        padding: 20px;
        background: white;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    label {
        display: block;
        margin-top: 10px;
    }

    input {
        width: 100%;
        padding: 6px;
        margin-top: 4px;
        box-sizing: border-box;
    }

    button {
        margin-top: 15px;
        width: 100%;
        padding: 8px;
        cursor: pointer;
    }
</style>
</head>

<body>

<div class="form-box">
    <form action="register" method="post">
        <label>Username</label>
        <input name="username" required />

        <label>Password</label>
        <input type="password" name="password" required />

        <button type="submit">Register</button>
    </form>
</div>

</body>
</html>
