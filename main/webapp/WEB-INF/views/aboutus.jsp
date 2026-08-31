<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>About Us - JRAMS</title>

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
            max-width: 1000px;
            margin: 60px auto;
            padding: 20px;
        }

        .content {
            background: white;
            padding: 45px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 25px;
        }

        h2 {
            color: #2563eb;
            margin-top: 25px;
            margin-bottom: 12px;
        }

        p {
            line-height: 1.8;
            color: #555;
            font-size: 16px;
        }

        .features {
            display: flex;
            gap: 20px;
            margin-top: 30px;
        }

        .card {
            flex: 1;
            padding: 25px;
            background: #f8fafc;
            border-radius: 8px;
            text-align: center;
        }

        .card h3 {
            color: #1e293b;
            margin-bottom: 10px;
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

            <a href="${pageContext.request.contextPath}/about">
                About Us
            </a>

            <a href="${pageContext.request.contextPath}/jobs">
                Jobs
            </a>

            <a href="${pageContext.request.contextPath}/contact">
                Contact
            </a>

            <a href="${pageContext.request.contextPath}/login">
                Login
            </a>

            <a href="${pageContext.request.contextPath}/register">
                Register
            </a>

        </div>

    </div>


    <!-- About Us Content -->

    <div class="container">

        <div class="content">

            <h1>
                About JRAMS
            </h1>

            <p>
                JRAMS stands for Job Recruitment & Applicant Tracking System.
                It is a web-based application designed to simplify the
                recruitment process for both applicants and recruiters.
            </p>

            <h2>
                Our Purpose
            </h2>

            <p>
                The main purpose of JRAMS is to provide a simple platform
                where applicants can search for jobs, view job details,
                register their profiles and apply for suitable job
                opportunities.
            </p>

            <h2>
                What We Provide
            </h2>

            <div class="features">

                <div class="card">

                    <h3>
                        Job Search
                    </h3>

                    <p>
                        Applicants can search and explore available
                        job opportunities.
                    </p>

                </div>


                <div class="card">

                    <h3>
                        Online Application
                    </h3>

                    <p>
                        Applicants can apply for jobs through the
                        online application system.
                    </p>

                </div>


                <div class="card">

                    <h3>
                        Application Tracking
                    </h3>

                    <p>
                        Applicants can track their submitted
                        job applications.
                    </p>

                </div>

            </div>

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