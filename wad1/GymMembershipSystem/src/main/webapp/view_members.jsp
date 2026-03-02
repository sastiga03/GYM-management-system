<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*, com.gym.model.Member" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Members</title>

<style>
    body {
        margin: 0;
        font-family: Arial, sans-serif;
        min-height: 100vh;
        background: linear-gradient(135deg, #141e30, #243b55);
        padding: 30px;
    }

    h1 {
        text-align: center;
        color: white;
        margin-bottom: 30px;
    }

    table {
        width: 90%;
        margin: auto;
        border-collapse: collapse;
        background: white;
        border-radius: 10px;
        overflow: hidden;
        box-shadow: 0 10px 25px rgba(0,0,0,0.5);
    }

    th, td {
        padding: 12px;
        text-align: center;
    }

    th {
        background: #243b55;
        color: white;
    }

    tr:nth-child(even) {
        background: #f2f2f2;
    }

    .btn-delete {
        background: #e74c3c;
        color: white;
        padding: 8px 14px;
        border-radius: 20px;
        text-decoration: none;
        font-weight: bold;
    }

    .btn-delete:hover {
        background: #c0392b;
    }

    .top-btn {
        display: inline-block;
        margin: 10px;
        background: linear-gradient(to right, #00c6ff, #0072ff);
        color: white;
        padding: 10px 25px;
        border-radius: 25px;
        text-decoration: none;
        font-weight: bold;
    }

    .top-btn:hover {
        opacity: 0.9;
    }

    .center {
        text-align: center;
    }

    .no-data {
        text-align: center;
        font-weight: bold;
        padding: 20px;
    }
</style>
</head>

<body>

<h1>📋 Gym Members List</h1>

<div class="center">
    <a href="index.jsp" class="top-btn">🏠 Home</a>
    <a href="add_member.jsp" class="top-btn">➕ Add Member</a>
</div>

<br>

<table>
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Membership Type</th>
        <th>Start Date</th>
        <th>End Date</th>
        <th>Action</th>
    </tr>

<%
    List<Member> list = (List<Member>) request.getAttribute("members");

    if(list != null && !list.isEmpty()){
        for(Member m : list){
%>

    <tr>
        <td><%= m.getMemberId() %></td>
        <td><%= m.getName() %></td>
        <td><%= m.getMembershipType() %></td>
        <td><%= m.getStartDate() %></td>
        <td><%= m.getEndDate() %></td>
        <td>
            <a href="DeleteMemberServlet?id=<%=m.getMemberId()%>"
               class="btn-delete"
               onclick="return confirm('Are you sure you want to delete this member?');">
               Delete
            </a>
        </td>
    </tr>

<%
        }
    } else {
%>

    <tr>
        <td colspan="6" class="no-data">No Members Found</td>
    </tr>

<%
    }
%>

</table>

</body>
</html>