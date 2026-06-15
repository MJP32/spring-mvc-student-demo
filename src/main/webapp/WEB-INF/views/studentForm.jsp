<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Form</title>
    <style>
        body { font-family: sans-serif; margin: 40px; }
        label { display: inline-block; width: 160px; margin: 6px 0; }
        .error { color: #c0392b; font-size: 0.9em; margin-left: 8px; }
        input { padding: 4px; }
        button { margin-top: 12px; padding: 6px 16px; }
    </style>
</head>
<body>
    <h1>Enter Student Details</h1>

    <form:form modelAttribute="student" action="student" method="post">
        <div>
            <label for="studentId">Student ID:</label>
            <form:input path="studentId"/>
            <form:errors path="studentId" cssClass="error"/>
        </div>
        <div>
            <label for="firstName">First Name:</label>
            <form:input path="firstName"/>
            <form:errors path="firstName" cssClass="error"/>
        </div>
        <div>
            <label for="middleName">Middle Name:</label>
            <form:input path="middleName"/>
            <form:errors path="middleName" cssClass="error"/>
        </div>
        <div>
            <label for="email">Email Address:</label>
            <form:input path="email"/>
            <form:errors path="email" cssClass="error"/>
        </div>
        <div>
            <label for="mobileNumber">Mobile Number:</label>
            <form:input path="mobileNumber"/>
            <form:errors path="mobileNumber" cssClass="error"/>
        </div>
        <div>
            <label for="age">Age:</label>
            <form:input path="age"/>
            <form:errors path="age" cssClass="error"/>
        </div>
        <button type="submit">Submit</button>
    </form:form>
</body>
</html>
