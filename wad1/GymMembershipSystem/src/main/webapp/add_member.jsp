<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Member</title>

<style>
    body {
        margin: 0;
        font-family: Arial;
        height: 100vh;
        background: linear-gradient(135deg, #11998e, #38ef7d);
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .form-box {
        background: white;
        padding: 30px;
        border-radius: 15px;
        width: 400px;
        box-shadow: 0 10px 25px rgba(0,0,0,0.4);
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
    }

    input {
        width: 100%;
        padding: 10px;
        margin: 10px 0;
        border-radius: 8px;
        border: 1px solid #ccc;
    }

    button {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 25px;
        background: #11998e;
        color: white;
        font-size: 16px;
        font-weight: bold;
        cursor: pointer;
    }

    button:hover {
        background: #0c7b6c;
    }
</style>
</head>

<body>
<div class="form-box">
    <h2>Add Member</h2>

    <form action="AddMemberServlet" method="post">
        <input type="text" name="name" placeholder="Member Name" required>
        <input type="text" name="membershiptype" placeholder="Membership Type" required>
        <input type="date" name="startdate" required>
        <input type="date" name="enddate" required>
        <button type="submit">Add Member</button>
    </form>
</div>
</body>
</html>