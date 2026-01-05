<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration</title>

<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f5f5f5;
    }

    .form-box {
        width: 350px;
        margin: 60px auto;
        padding: 20px;
        background: #ffffff;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    h2 {
        text-align: center;
        margin-bottom: 15px;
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
		background-color: #007bff;   /* highlighted blue */
		color: white;
		border: none;
		border-radius: 4px;
    }
</style>
</head>

<body>

<div class="form-box">
    <h2>Registration</h2>

    <form action="save" method="post">
        <label>Name</label>
        <input name="name" required />

        <label>Email</label>
        <input name="email" required />

        <label>Designation</label>
        <input name="designation" required />

        <label>Salary</label>
        <input name="salary" required />

        <button type="submit">Save</button>
    </form>
</div>

</body>
</html>
