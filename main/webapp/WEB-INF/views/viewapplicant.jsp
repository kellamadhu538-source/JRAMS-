<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>

    <meta charset="UTF-8">

    <title>View Applicants - JRAMS</title>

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

        .table-container {
            background: white;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.1);
            overflow-x: auto;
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

        tr:hover {
            background: #f8fafc;
        }

        .btn {
            display: inline-block;
            padding: 8px 15px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .btn:hover {
            background: #1d4ed8;
        }

        .delete-btn {
            background: #dc2626;
        }

        .delete-btn:hover {
            background: #b91c1c;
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

    <!-- Navigation Bar -->

    <div class="navbar">

        <div class="logo">
            JRAMS Admin
        </div>

        <div class="nav-links">

            <a href="${pageContext.request.contextPath}/">
                Home
            </a>

            

            <a href="${pageContext.request.contextPath}/jobs">
                Jobs
            </a>

        </div>

    </div>


    <!-- Applicants -->

    <div class="container">

        <h1>
            Registered Applicants
        </h1>


        <div class="table-container">

            <c:choose>

                <c:when test="${not empty applicants}">

                    <table>

                        <thead>

                            <tr>

                                <th>
                                    ID
                                </th>

                                <th>
                                    Name
                                </th>

                                <th>
                                    Email
                                </th>

                                <th>
                                    Phone
                                </th>

                                <th>
                                    Qualification
                                </th>

                                <th>
                                    Skills
                                </th>

                                <th>
                                    Action
                                </th>

                            </tr>

                        </thead>


                        <tbody>

                            <c:forEach var="applicant"
                                       items="${applicants}">

                                <tr>

                                    <td>
                                        ${applicant.id}
                                    </td>

                                    <td>
                                        ${applicant.name}
                                    </td>

                                    <td>
                                        ${applicant.email}
                                    </td>

                                    <td>
                                        ${applicant.phone}
                                    </td>

                                    <td>
                                        ${applicant.qualification}
                                    </td>

                                    <td>
                                        ${applicant.skills}
                                    </td>

                                    <td>

                                        <a class="btn"
                                           href="${pageContext.request.contextPath}/edit-applicant?id=${applicant.id}">
                                            Edit
                                        </a>

                                        <a class="btn delete-btn"
                                           href="${pageContext.request.contextPath}/delete-applicant?id=${applicant.id}"
                                           onclick="return confirm('Are you sure you want to delete this applicant?');">
                                            Delete
                                        </a>

                                    </td>

                                </tr>

                            </c:forEach>

                        </tbody>

                    </table>

                </c:when>


                <c:otherwise>

                    <div class="no-data">

                        <h2>
                            No Applicants Found
                        </h2>

                        <p>
                            There are currently no registered applicants.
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