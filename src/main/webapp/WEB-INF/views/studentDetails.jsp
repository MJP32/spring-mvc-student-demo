<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Details</title>
    <style>
        body { font-family: sans-serif; margin: 40px; }
        table { border-collapse: collapse; }
        th, td { border: 1px solid #ccc; padding: 8px 14px; text-align: left; }
        th { background: #f4f4f4; }
        a { display: inline-block; margin-top: 16px; }
    </style>
</head>
<body>
    <h1>Student Details</h1>

    <table>
        <tr><th>Student ID</th><td><c:out value="${student.studentId}"/></td></tr>
        <tr><th>First Name</th><td><c:out value="${student.firstName}"/></td></tr>
        <tr><th>Middle Name</th><td><c:out value="${student.middleName}"/></td></tr>
        <tr><th>Email Address</th><td><c:out value="${student.email}"/></td></tr>
        <tr><th>Mobile Number</th><td><c:out value="${student.mobileNumber}"/></td></tr>
        <tr><th>Age</th><td><c:out value="${student.age}"/></td></tr>
    </table>

    <a href="student">&larr; Enter another student</a>
</body>
</html>
