<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Applicant Dashboard - JRAMS</title>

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
            margin-bottom: 40px;
        }

        .welcome {
            background: white;
            padding: 30px;
            text-align: center;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
            margin-bottom: 35px;
        }

        .welcome h2 {
            color: #2563eb;
            margin-bottom: 12px;
        }

        .welcome p {
            color: #666;
            font-size: 16px;
        }

        .dashboard {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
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
            color: #1e293b;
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
                My Applications
            </a>

        </div>

    </div>


    <!-- Applicant Dashboard -->

    <div class="container">

        <h1>
            Applicant Dashboard
        </h1>


        <div class="welcome">

            <h2>
                Welcome to JRAMS
            </h2>

            <p>
                Search for jobs, apply for suitable positions,
                and track your applications.
            </p>

        </div>


        <div class="dashboard">

            <!-- Search Jobs -->

            <div class="card">

                <h2>
                    Search Jobs
                </h2>

                <p>
                    Find job opportunities based on your
                    skills and qualification.
                </p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/jobs">
                    View Jobs
                </a>

            </div>


            <!-- My Profile -->

            <div class="card">

                <h2>
                    My Profile
                </h2>

                <p>
                    View and manage your personal and
                    professional information.
                </p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/profile">
                    View Profile
                </a>

            </div>


            <!-- Applications -->

            <div class="card">

                <h2>
                    My Applications
                </h2>

                <p>
                    Check the jobs you have applied for
                    and track their application status.
                </p>

                <a class="btn"
                   href="${pageContext.request.contextPath}/applications">
                    View Applications
                </a>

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