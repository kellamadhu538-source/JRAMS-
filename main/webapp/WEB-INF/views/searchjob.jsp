<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
	
	<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Search Jobs - JRAMS</title>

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
            margin-bottom: 30px;
        }

        .search-box {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
            margin-bottom: 35px;
        }

        .search-form {
            display: flex;
            gap: 15px;
        }

        .search-form input {
            flex: 1;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 15px;
        }

        .search-btn {
            padding: 12px 25px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 15px;
        }

        .search-btn:hover {
            background: #1d4ed8;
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
            margin-bottom: 15px;
        }

        .job-card p {
            color: #666;
            margin: 8px 0;
        }

        .job-card strong {
            color: #1e293b;
        }

        .btn {
            display: inline-block;
            margin-top: 18px;
            padding: 10px 20px;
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

    <!-- Navigation Bar -->

    <div class="navbar">

        <div class="logo">
            JRAMS
        </div>

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/">
                Home
            </a>

            <a href="${pageContext.request.contextPath}/jobs">
                Jobs
            </a>

            <a href="${pageContext.request.contextPath}/profile">
                My Profile
            </a>

            <a href="${pageContext.request.contextPath}/applications">
                Applications
            </a>

        </div>

    </div>


    <!-- Search Jobs -->

    <div class="container">

        <h1>
            Search Jobs
        </h1>


        <div class="search-box">

            <form class="search-form"
                  action="${pageContext.request.contextPath}/search"
                  method="get">

                <input type="text"
                       name="keyword"
                       placeholder="Search by job title, company or skills">

                <button type="submit"
                        class="search-btn">
                    Search
                </button>

            </form>

        </div>


        <!-- Job Results -->

        <div class="jobs">

            <c:choose>

                <c:when test="${not empty jobs}">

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

                            <a class="btn"
                               href="${pageContext.request.contextPath}/job-details?id=${job.id}">
                                View Details
                            </a>

                        </div>

                    </c:forEach>

                </c:when>


                <c:otherwise>

                    <div class="job-card">

                        <h2>
                            No Jobs Found
                        </h2>

                        <p>
                            No job opportunities are currently available.
                        </p>

                    </div>

                </c:otherwise>

            </c:choose>

        </div>

    </div>


    <!-- Footer -->

    <footer>

        <p style="color:white;">
            © 2026 JRAMS - Job Recruitment & Applicant Tracking System
        </p>

    </footer>

</body>
</html>