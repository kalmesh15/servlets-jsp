<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib prefix="kd" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Get Accounts</title>

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: #f8fafc;
            padding: 40px;
            color: #1f2937;
        }

        .container {
            width: 95%;
            margin: auto;
        }

        h2 {
            text-align: center;
            color: #dc2626;
            margin-bottom: 25px;
        }

        .table-container {
            background: white;
            padding: 20px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 900px;
        }

        th {
            background: #dc2626;
            color: white;
            padding: 14px 12px;
            text-align: center;
            font-size: 14px;
        }

        td {
            padding: 13px 12px;
            text-align: center;
            border-bottom: 1px solid #e5e7eb;
            font-size: 14px;
        }

        tbody tr:hover {
            background: #fff7f7;
        }

        .action-container {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
        }

        .action-btn {
            width: 36px;
            height: 36px;
            display: flex;
            justify-content: center;
            align-items: center;
            border-radius: 7px;
            text-decoration: none;
            font-size: 18px;
            transition: 0.2s;
        }

        .update-btn {
            background: #eff6ff;
            color: #2563eb;
            border: 1px solid #bfdbfe;
        }

        .update-btn:hover {
            background: #2563eb;
            color: white;
        }

        .delete-btn {
            background: #fef2f2;
            color: #dc2626;
            border: 1px solid #fecaca;
        }

        .delete-btn:hover {
            background: #dc2626;
            color: white;
        }

        .back-container {
            text-align: center;
            margin-top: 25px;
        }

        .login-link {
            display: inline-block;
            background: #dc2626;
            color: white;
            padding: 10px 18px;
            text-decoration: none;
            border-radius: 7px;
            font-weight: bold;
        }

        .login-link:hover {
            background: #b91c1c;
        }

    </style>

</head>

<body>

<div class="container">

    <h2>
        User Accounts
    </h2>


    <div class="table-container">

        <table>

            <thead>

                <tr>

                    <th>Sl.No</th>
                    <th>Full Name</th>
                    <th>Email</th>
                    <th>Mobile No</th>
                    <th>Role</th>
                    <th>Qualification</th>
                    <th>Skills</th>
                    <th>Location</th>
                    <th>Action</th>

                </tr>

            </thead>


            <tbody>

            <kd:forEach items="${dtos}" var="dto">

                <tr>

                    <td>${dto.getId()}</td>

                    <td>${dto.getFullName()}</td>

                    <td>${dto.getEmail()}</td>

                    <td>${dto.getPhone()}</td>

                    <td>${dto.getRole()}</td>

                    <td>${dto.getQualification()}</td>

                    <td>${dto.getSkills()}</td>

                    <td>${dto.getLocation()}</td>

                    <td>

                        <div class="action-container">

                            <a href="fetchAccount?id=${dto.getId()}"
                               class="action-btn update-btn"
                               title="Update">
                                &#9998;
                            </a>

                            <a href="delete?id=${dto.getId()}"
                               class="action-btn delete-btn"
                               title="Delete">
                                &#128465;
                            </a>

                        </div>

                    </td>

                </tr>

            </kd:forEach>

            </tbody>

        </table>

    </div>


    <div class="back-container">

        <a href="index.jsp" class="login-link">
            Back to Home
        </a>

    </div>

</div>

</body>

</html>