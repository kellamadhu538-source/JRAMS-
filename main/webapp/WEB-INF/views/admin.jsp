<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - JRAMS</title>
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

        .nav-links a:hover {
            text-decoration: underline;
        }

        .container {
            max-width: 1100px;
            margin: 50px auto;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 25px;
        }

        .alert-success {
            max-width: 600px;
            margin: 0 auto 25px auto;
            background: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
            padding: 14px;
            border-radius: 8px;
            text-align: center;
            font-weight: bold;
        }

        .dashboard {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
            margin-bottom: 40px;
        }

        .card {
            width: 280px;
            background: white;
            padding: 30px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        .card h2 {
            color: #2563eb;
            margin-bottom: 15px;
        }

        .card p {
            color: #666;
            line-height: 1.6;
            margin-bottom: 20px;
        }

        .btn {
            display: inline-block;
            padding: 11px 22px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .job-form {
            max-width: 600px;
            margin: 0 auto;
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        .job-form h2 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 25px;
        }

        label {
            display: block;
            margin-top: 15px;
            margin-bottom: 7px;
            font-weight: bold;
        }

        input {
            width: 100%;
            padding: 11px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 15px;
        }

        .submit-btn {
            width: 100%;
            margin-top: 25px;
            padding: 13px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
        }

        .submit-btn:hover {
            background: #1d4ed8;
        }

        footer {
            margin-top: 50px;
            text-align: center;
            background: #1e293b;
            color: white;
            padding: 20px;
        }
    </style>
</head>
<body>

    <!-- Navigation Bar -->
    <div class="navbar">
        <div class="logo">JRAMS Admin</div>
        <div class="nav-links">
            <a href="${pageContext.request.contextPath}/">Home</a>
            <a href="${pageContext.request.contextPath}/jobs">View Jobs</a>
            <a href="${pageContext.request.contextPath}/applicants">View Applicants</a>
            <a href="${pageContext.request.contextPath}/applications">Applications</a>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </div>
    </div>

    <!-- Admin Dashboard -->
    <div class="container">
        <h1>Admin Dashboard</h1>

        <c:if test="${not empty param.status}">
            <div class="alert-success">
                ${param.status}
            </div>
        </c:if>

        <div class="dashboard">
            <div class="card">
                <h2>View Jobs</h2>
                <p>View and manage all job opportunities posted in the recruitment system.</p>
                <a class="btn" href="${pageContext.request.contextPath}/jobs">View Jobs</a>
            </div>

            <div class="card">
                <h2>Applicants</h2>
                <p>View registered candidates and manage applicant profiles.</p>
                <a class="btn" href="${pageContext.request.contextPath}/applicants">View Applicants</a>
            </div>

            <div class="card">
                <h2>Applications</h2>
                <p>View all submitted job applications across listings.</p>
                <a class="btn" href="${pageContext.request.contextPath}/applications">View Applications</a>
            </div>
        </div>

        <!-- Add / Edit Job Form -->
        <div class="job-form" id="addJob">
            <h2><c:choose><c:when test="${not empty job.id}">Edit Job</c:when><c:otherwise>Add New Job</c:otherwise></c:choose></h2>

            <form action="${pageContext.request.contextPath}/${not empty job.id ? 'edit-job' : 'add-job'}" method="post">
                <c:if test="${not empty job.id}">
                    <input type="hidden" name="id" value="${job.id}" />
                </c:if>

                <label>Job Title</label>
                <input type="text" name="title" value="${job.title}" placeholder="Example: Java Developer" required>

                <label>Company</label>
                <input type="text" name="company" value="${job.company}" placeholder="Enter company name" required>

                <label>Location</label>
                <input type="text" name="location" value="${job.location}" placeholder="Example: Hyderabad" required>

                <label>Salary</label>
                <input type="number" name="salary" value="${job.salary}" placeholder="Enter salary" step="0.01" required>

                <label>Skills</label>
                <input type="text" name="skills" value="${job.skills}" placeholder="Example: Java, Spring Boot, SQL" required>

                <button type="submit" class="submit-btn">
                    <c:choose><c:when test="${not empty job.id}">Update Job</c:when><c:otherwise>Add Job</c:otherwise></c:choose>
                </button>
            </form>
        </div>
    </div>

    <!-- Footer -->
    <footer>
        <p style="color:white;">© 2026 JRAMS - Job Recruitment & Applicant Tracking System</p>
    </footer>

</body>
</html>