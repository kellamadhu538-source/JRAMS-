<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Available Jobs - JRAMS</title>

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
            max-width: 1200px;
            margin: 50px auto;
            padding: 20px;
        }

        h1 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 35px;
        }

        .jobs {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
        }

        .job-card {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        .job-card h2 {
            color: #2563eb;
            margin-bottom: 18px;
        }

        .job-card p {
            margin: 10px 0;
            color: #666;
            line-height: 1.5;
        }

        .job-card strong {
            color: #1e293b;
        }

        .btn {
            display: inline-block;
            margin-top: 18px;
            padding: 10px 18px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .edit-btn {
            background: #16a34a;
        }

        .edit-btn:hover {
            background: #15803d;
        }

        .delete-btn {
            background: #dc2626;
        }

        .delete-btn:hover {
            background: #b91c1c;
        }

        .no-data {
            background: white;
            padding: 40px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        .no-data h2 {
            color: #1e293b;
            margin-bottom: 10px;
        }

        .no-data p {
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

    <!-- Navigation Bar -->

    <div class="navbar">

        <div class="logo">
            JRAMS
        </div>

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/">
                Home
            </a>

            <c:choose>
                <c:when test="${sessionScope.role eq 'admin' || sessionScope.email eq 'admin@jrams.com'}">
                    <a href="${pageContext.request.contextPath}/admin">
                        Admin Dashboard
                    </a>

                    <a href="${pageContext.request.contextPath}/applicants">
                        Applicants
                    </a>

                    <a href="${pageContext.request.contextPath}/applications">
                        Applications
                    </a>

                    <a href="${pageContext.request.contextPath}/logout">
                        Logout
                    </a>
                </c:when>

                <c:when test="${not empty sessionScope.email}">
                    <a href="${pageContext.request.contextPath}/applicant">
                        Dashboard
                    </a>

                    <a href="${pageContext.request.contextPath}/profile">
                        My Profile
                    </a>

                    <a href="${pageContext.request.contextPath}/applications">
                        My Applications
                    </a>

                    <a href="${pageContext.request.contextPath}/logout">
                        Logout
                    </a>
                </c:when>

                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/about">
                        About Us
                    </a>

                    <a href="${pageContext.request.contextPath}/login">
                        Login
                    </a>

                    <a href="${pageContext.request.contextPath}/register">
                        Register
                    </a>
                </c:otherwise>
            </c:choose>

        </div>

    </div>


    <!-- Jobs -->

    <div class="container">

        <h1>
            Available Jobs
        </h1>


        <c:choose>

            <c:when test="${not empty jobs}">

                <div class="jobs">

                    <c:forEach var="job" items="${jobs}">

                        <div class="job-card">

                            <h2>
                                ${job.title}
                            </h2>

                            <p>
                                <strong>Company:</strong>
                                ${job.company}
                            </p>

                            <p>
                                <strong>Location:</strong>
                                ${job.location}
                            </p>

                            <p>
                                <strong>Salary:</strong>
                                ₹${job.salary}
                            </p>

                            <p>
                                <strong>Skills:</strong>
                                ${job.skills}
                            </p>


                            <c:choose>
                                <c:when test="${sessionScope.role eq 'admin' || sessionScope.email eq 'admin@jrams.com'}">
                                    <!-- Admin Action Buttons -->
                                    <a class="btn edit-btn"
                                       href="${pageContext.request.contextPath}/edit-job?id=${job.id}">
                                        Edit Job
                                    </a>

                                    <a class="btn delete-btn"
                                       href="${pageContext.request.contextPath}/delete-job?id=${job.id}"
                                       onclick="return confirm('Are you sure you want to delete this job?');">
                                        Delete Job
                                    </a>
                                </c:when>

                                <c:otherwise>
                                    <!-- Applicant Apply Button -->
                                    <a class="btn"
                                       href="${pageContext.request.contextPath}/apply?jobId=${job.id}">
                                        Apply Now
                                    </a>
                                </c:otherwise>
                            </c:choose>

                        </div>

                    </c:forEach>

                </div>

            </c:when>


            <c:otherwise>

                <div class="no-data">

                    <h2>
                        No Jobs Available
                    </h2>

                    <p>
                        There are currently no job opportunities available.
                    </p>

                </div>

            </c:otherwise>

        </c:choose>

    </div>


    <!-- Footer -->

    <footer>

        <p style="color:white;">
            © 2026 JRAMS - Job Recruitment & Applicant Tracking System
        </p>

    </footer>

</body>
</html>