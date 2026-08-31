<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Job Details - JRAMS</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f5f7fa;
            color: #333;
        }

        .navbar {
            background: #1e293b;
            padding: 18px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            color: white;
            font-size: 24px;
            font-weight: bold;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 25px;
            font-size: 16px;
        }

        .container {
            max-width: 700px;
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        h1 {
            color: #1e293b;
            margin-bottom: 20px;
        }

        .detail-item {
            margin-bottom: 15px;
            font-size: 16px;
        }

        .detail-item strong {
            color: #1e293b;
        }

        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 24px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        footer {
            margin-top: 60px;
            text-align: center;
            background: #1e293b;
            color: white;
            padding: 20px;
        }
    </style>
</head>
<body>

    <div class="navbar">
        <div class="logo">JRAMS</div>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/jobs">Jobs</a>
        </div>
    </div>

    <div class="container">
        <c:choose>
            <c:when test="${not empty job}">
                <h1>${job.title}</h1>
                <div class="detail-item"><strong>Company:</strong> ${job.company}</div>
                <div class="detail-item"><strong>Location:</strong> ${job.location}</div>
                <div class="detail-item"><strong>Salary:</strong> ₹${job.salary}</div>
                <div class="detail-item"><strong>Required Skills:</strong> ${job.skills}</div>

                <a class="btn" href="${pageContext.request.contextPath}/apply?jobId=${job.id}">Apply Now</a>
                <a class="btn" style="background:#64748b;" href="${pageContext.request.contextPath}/jobs">Back to Jobs</a>
            </c:when>
            <c:otherwise>
                <h2>Job Not Found</h2>
                <a class="btn" href="${pageContext.request.contextPath}/jobs">Back to Jobs</a>
            </c:otherwise>
        </c:choose>
    </div>

    <footer>
        <p style="color:white;">© 2026 JRAMS - Job Recruitment & Applicant Tracking System</p>
    </footer>

</body>
</html>
