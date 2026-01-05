<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <title>Home</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            text-align: center;
            margin-top: 60px;
        }

        h2 {
            color: crimson;
            margin-bottom: 30px;
        }

        .btn {
            width: 220px;
            padding: 10px;
            margin: 10px;
            font-size: 15px;
            cursor: pointer;
            border: none;
            border-radius: 4px;
            color: white;
        }

        .btn-register {
            background-color: #007bff;   /* blue */
        }

        .btn-details {
            background-color: #28a745;   /* green */
        }

        .btn:hover {
            opacity: 0.9;
        }
    </style>
</head>

<body>

    <h2>
        Welcome ${username}
    </h2>

    <form action="${pageContext.request.contextPath}/employees/add" method="get">
        <button type="submit" class="btn btn-register">
            Employee Registration
        </button>
    </form>

    <form action="${pageContext.request.contextPath}/employees" method="get">
        <button type="submit" class="btn btn-details">
            Employee Details
        </button>
    </form>

</body>
</html>
