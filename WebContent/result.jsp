<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Result</title>

    <style>
    body {
        font-family: Arial;
        background: linear-gradient(to right, #e8f5e9, #f5f5f5);
        text-align: center;
        margin-top: 100px;
    }

    .box {
        background: white;
        display: inline-block;
        padding: 25px;
        border-radius: 10px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    h2 {
        color: #2e7d32;
    }

    .amount {
        font-size: 26px;
        font-weight: bold;
        margin: 15px 0;
        color: #1b5e20;
    }

    a {
        text-decoration: none;
        background-color: #2196F3;
        color: white;
        padding: 8px 15px;
        border-radius: 5px;
    }

    a:hover {
        background-color: #1565c0;
    }
    </style>
</head>

<body>

<div class="box">
    <h2>Split Result</h2>

    <div class="amount">
        &#8377; ${result}
    </div>

    <p>Each person pays equally</p>

    <br>
    <a href="index.jsp">Back</a>
</div>

</body>
</html>