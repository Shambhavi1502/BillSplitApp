<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Bill Split Calculator</title>

    <style>
    body {
        font-family: Arial;
        background: linear-gradient(to right, #e3f2fd, #f5f5f5);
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
        margin-bottom: 20px;
        color: #333;
    }

    input {
        padding: 8px;
        margin: 8px;
        border-radius: 5px;
        border: 1px solid #ccc;
        width: 180px;
    }

    button {
        padding: 8px 15px;
        background-color: #4CAF50;
        color: white;
        border: none;
        border-radius: 5px;
        cursor: pointer;
    }

    button:hover {
        background-color: #388e3c;
    }
    </style>
</head>

<body>

<div class="box">
    <h2>Bill Split Calculator</h2>

    <form action="BillServlet" method="post">
        <input type="number" name="bill" placeholder="Enter Total Bill" required><br>
        <input type="number" name="people" placeholder="Number of People" required><br>
        <button type="submit">Calculate</button>
    </form>
</div>

</body>
</html>