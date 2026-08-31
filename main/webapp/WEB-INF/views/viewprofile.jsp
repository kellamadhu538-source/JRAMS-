<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>My Profile - JRAMS</title>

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
            width: 600px;
            margin: 50px auto;
            background: white;
            padding: 40px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        h1 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 30px;
        }

        .profile-item {
            padding: 15px;
            border-bottom: 1px solid #ddd;
        }

        .profile-item:last-child {
            border-bottom: none;
        }

        .profile-item strong {
            display: inline-block;
            width: 160px;
            color: #1e293b;
        }

        .profile-item span {
            color: #666;
        }

        .actions {
            text-align: center;
            margin-top: 30px;
        }

        .btn {
            display: inline-block;
            padding: 11px 22px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
            margin: 5px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .back-btn {
            background: #64748b;
        }

        .back-btn:hover {
            background: #475569;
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

            <a href="${pageContext.request.contextPath}/applications">
                My Applications
            </a>

        </div>

    </div>


    <!-- Profile -->

    <div class="container">

        <h1>
            My Profile
        </h1>


        <div class="profile-item">

            <strong>
                Full Name:
            </strong>

            <span>
                ${applicant.name}
            </span>

        </div>


        <div class="profile-item">

            <strong>
                Email:
            </strong>

            <span>
                ${applicant.email}
            </span>

        </div>


        <div class="profile-item">

            <strong>
                Phone:
            </strong>

            <span>
                ${applicant.phone}
            </span>

        </div>


        <div class="profile-item">

            <strong>
                Qualification:
            </strong>

            <span>
                ${applicant.qualification}
            </span>

        </div>


        <div class="profile-item">

            <strong>
                Skills:
            </strong>

            <span>
                ${applicant.skills}
            </span>

        </div>


        <!-- Buttons -->

        <div class="actions">

            <a class="btn"
               href="${pageContext.request.contextPath}/edit-profile?id=${applicant.id}">
                Edit Profile
            </a>

            <a class="btn back-btn"
               href="${pageContext.request.contextPath}/applicant">
                Back
            </a>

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