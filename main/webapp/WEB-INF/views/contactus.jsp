<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>Contact Us - JRAMS</title>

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

        h1 {
            text-align: center;
            color: #1e293b;
            margin-bottom: 35px;
        }

        .contact-section {
            display: flex;
            gap: 30px;
        }

        .contact-info,
        .contact-form {
            flex: 1;
            background: white;
            padding: 35px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
        }

        h2 {
            color: #2563eb;
            margin-bottom: 20px;
        }

        .info {
            margin-bottom: 20px;
        }

        .info h3 {
            color: #1e293b;
            margin-bottom: 7px;
        }

        .info p {
            color: #666;
            line-height: 1.6;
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
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 15px;
        }

        textarea {
            height: 120px;
            resize: none;
        }

        .btn {
            margin-top: 20px;
            padding: 12px 25px;
            background: #2563eb;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 15px;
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


    <!-- Contact Section -->

    <div class="container">

        <h1>
            Contact Us
        </h1>

        <div class="contact-section">

            <!-- Contact Information -->

            <div class="contact-info">

                <h2>
                    Get In Touch
                </h2>

                <div class="info">

                    <h3>
                        Address
                    </h3>

                    <p>
                        JRAMS Recruitment Services
                    </p>

                </div>

                <div class="info">

                    <h3>
                        Email
                    </h3>

                    <p>
                        support@jrams.com
                    </p>

                </div>

                <div class="info">

                    <h3>
                        Phone
                    </h3>

                    <p>
                        +91 98765 43210
                    </p>

                </div>

                <div class="info">

                    <h3>
                        Working Hours
                    </h3>

                    <p>
                        Monday - Saturday<br>
                        9:00 AM - 6:00 PM
                    </p>

                </div>

            </div>


            <!-- Contact Form -->

            <div class="contact-form">

                <h2>
                    Send Us a Message
                </h2>

                <form>

                    <label>
                        Name
                    </label>

                    <input type="text"
                           name="name"
                           placeholder="Enter your name"
                           required>


                    <label>
                        Email
                    </label>

                    <input type="email"
                           name="email"
                           placeholder="Enter your email"
                           required>


                    <label>
                        Subject
                    </label>

                    <input type="text"
                           name="subject"
                           placeholder="Enter subject"
                           required>


                    <label>
                        Message
                    </label>

                    <textarea name="message"
                              placeholder="Enter your message"
                              required></textarea>


                    <button type="submit"
                            class="btn">
                        Send Message
                    </button>

                </form>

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