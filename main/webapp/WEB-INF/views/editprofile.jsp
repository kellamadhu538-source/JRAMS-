<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Edit Profile - JRAMS</title>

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
            width: 550px;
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

        label {
            display: block;
            margin-top: 15px;
            margin-bottom: 7px;
            font-weight: bold;
        }

        input,
        textarea {
            width: 100%;
            padding: 11px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 15px;
        }

        textarea {
            height: 80px;
            resize: vertical;
        }

        .btn {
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

        .btn:hover {
            background: #1d4ed8;
        }

        .back {
            text-align: center;
            margin-top: 20px;
        }

        .back a {
            color: #2563eb;
            text-decoration: none;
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


    <!-- Edit Profile -->

    <div class="container">

        <h1>
            Edit Profile
        </h1>

        <form action="${pageContext.request.contextPath}/update-profile"
              method="post">

            <input type="hidden"
                   name="id"
                   value="${applicant.id}">


            <label>
                Full Name
            </label>

            <input type="text"
                   name="name"
                   value="${applicant.name}"
                   placeholder="Enter your full name"
                   required>


            <label>
                Email
            </label>

            <input type="email"
                   name="email"
                   value="${applicant.email}"
                   placeholder="Enter your email"
                   required>


            <label>
                Password
            </label>

            <input type="password"
                   name="password"
                   value="${applicant.password}"
                   placeholder="Enter your password"
                   required>


            <label>
                Phone Number
            </label>

            <input type="tel"
                   name="phone"
                   value="${applicant.phone}"
                   placeholder="Enter your phone number"
                   required>


            <label>
                Qualification
            </label>

            <input type="text"
                   name="qualification"
                   value="${applicant.qualification}"
                   placeholder="Example: MCA, B.Tech"
                   required>


            <label>
                Skills
            </label>

            <textarea name="skills"
                      placeholder="Example: Java, Spring Boot, SQL"
                      required>${applicant.skills}</textarea>


            <button type="submit"
                    class="btn">
                Update Profile
            </button>

        </form>


        <div class="back">

            <a href="${pageContext.request.contextPath}/profile">
                Back to Profile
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