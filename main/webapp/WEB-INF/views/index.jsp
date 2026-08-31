<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">

    <title>JRAMS - Job Recruitment & Applicant Tracking System</title>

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

        .hero {
            text-align: center;
            padding: 100px 20px;
            background: white;
        }

        .hero h1 {
            font-size: 42px;
            color: #1e293b;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 19px;
            color: #666;
            margin-bottom: 35px;
        }

        .btn {
            display: inline-block;
            padding: 13px 28px;
            margin: 8px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .features {
            display: flex;
            justify-content: center;
            gap: 25px;
            padding: 60px 30px;
        }

        .card {
            width: 280px;
            padding: 30px;
            background: white;
            text-align: center;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }

        .card h2 {
            color: #1e293b;
            margin-bottom: 15px;
        }

        .card p {
            color: #666;
            line-height: 1.6;
        }

        footer {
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


    <!-- Hero Section -->

    <section class="hero">

        <h1>
            Job Recruitment & Applicant Tracking System
        </h1>

        <p>
            Find the right job and build your career with JRAMS.
        </p>

        <a class="btn"
           href="${pageContext.request.contextPath}/jobs">
            View Jobs
        </a>

        <a class="btn"
           href="${pageContext.request.contextPath}/register">
            Create Account
        </a>

    </section>


    <!-- Features -->

    <section class="features">

        <div class="card">

            <h2>Find Jobs</h2>

            <p>
                Search and explore available job opportunities
                based on your skills and qualification.
            </p>

        </div>


        <div class="card">

            <h2>Apply Online</h2>

            <p>
                Apply for suitable jobs and track your
                applications easily.
            </p>

        </div>


        <div class="card">

            <h2>Track Applications</h2>

            <p>
                Manage your job applications and check
                application status.
            </p>

        </div>

    </section>


    <!-- Footer -->

    <footer>

        <p>
            © 2026 JRAMS - Job Recruitment & Applicant Tracking System
        </p>

    </footer>

</body>
</html>