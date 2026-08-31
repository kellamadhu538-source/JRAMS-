<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Applications - JRAMS</title>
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
            max-width: 1000px;
            margin: 50px auto;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 35px;
        }

        .table-container {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #1e293b;
            color: white;
            padding: 14px;
            text-align: left;
        }

        td {
            padding: 13px;
            border-bottom: 1px solid #ddd;
        }

        .status-badge {
            display: inline-block;
            padding: 5px 12px;
            background: #2563eb;
            color: white;
            border-radius: 20px;
            font-size: 13px;
        }

        .no-data {
            text-align: center;
            padding: 30px;
            color: #666;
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
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>

    <div class="container">
        <h1>Submitted Applications</h1>

        <div class="table-container">
            <c:choose>
                <c:when test="${not empty applications}">
                    <table>
                        <thead>
                            <tr>
                                <th>Application ID</th>
                                <th>Applicant ID</th>
                                <th>Job ID</th>
                                <th>Status</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="app" items="${applications}">
                                <tr>
                                    <td>${app.id}</td>
                                    <td>${app.applicantId}</td>
                                    <td>${app.jobId}</td>
                                    <td><span class="status-badge">${app.status}</span></td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </c:when>
                <c:otherwise>
                    <div class="no-data">
                        <h2>No Applications Found</h2>
                        <p>No job applications have been submitted yet.</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>

    <footer>
        <p style="color:white;">© 2026 JRAMS - Job Recruitment & Applicant Tracking System</p>
    </footer>

</body>
</html>
