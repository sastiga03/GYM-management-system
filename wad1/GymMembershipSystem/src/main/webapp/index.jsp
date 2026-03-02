<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Gym Membership System</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, Helvetica, sans-serif;
        height: 100vh;
        background: linear-gradient(135deg, #1d2671, #c33764);
        display: flex;
        justify-content: center;
        align-items: center;
        color: black;
    }

    .container {
        background: rgba(0, 0, 0, 0.6);
        padding: 40px;
        border-radius: 15px;
        text-align: center;
        width: 400px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
    }

    h1 {
        margin-bottom: 30px;
        font-size: 28px;
    }

    .btn {
        display: block;
        text-decoration: none;
        background: #00c6ff;
        background: linear-gradient(to right, #00c6ff, #0072ff);
        color: white;
        padding: 15px;
        margin: 15px 0;
        border-radius: 30px;
        font-size: 18px;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn:hover {
        background: linear-gradient(to right, #0072ff, #00c6ff);
        transform: scale(1.05);
    }
</style>
</head>

<body>
    <div class="container">
        <h1>🏋️ Gym Membership System</h1>

        <a href="add_member.jsp" class="btn">➕ Add Member</a>
        <a href="ViewMemberServlet" class="btn">📋 View Members</a>
    </div>
</body>
</html>