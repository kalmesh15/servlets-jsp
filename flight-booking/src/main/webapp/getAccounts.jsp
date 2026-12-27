<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Passport System | Users</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f1f5f9;
            margin: 0;
            padding: 40px;
            color: #1e293b;
        }

        .container {
            width: 95%;
            max-width: 1250px;
            margin: auto;
        }

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .header h2 {
            margin: 0;
            color: #1e293b;
            font-size: 28px;
        }

        .header p {
            margin-top: 6px;
            color: #64748b;
            font-size: 14px;
        }

        .home-btn {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #2563eb;
            color: white;
            text-decoration: none;
            padding: 10px 17px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.2s;
        }

        .home-btn:hover {
            background: #1d4ed8;
        }

        .table-container {
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 950px;
        }

        th {
            background: #dc2626;
            color: white;
            padding: 14px 12px;
            text-align: center;
            font-size: 14px;
            font-weight: 600;
            white-space: nowrap;
        }

        th:first-child {
            border-radius: 7px 0 0 0;
        }

        th:last-child {
            border-radius: 0 7px 0 0;
        }

        td {
            padding: 13px 12px;
            text-align: center;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
            color: #334155;
        }

        tbody tr:hover {
            background: #fff7f7;
        }

        .action-container {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 9px;
        }

        .action-btn {
            width: 36px;
            height: 36px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 7px;
            text-decoration: none;
            font-size: 18px;
            transition: 0.2s;
        }

        .update-btn {
            background: #dbeafe;
            color: #2563eb;
        }

        .update-btn:hover {
            background: #2563eb;
            color: white;
        }

        .delete-btn {
            background: #fee2e2;
            color: #dc2626;
        }

        .delete-btn:hover {
            background: #dc2626;
            color: white;
        }

        .empty-message {
            text-align: center;
            padding: 30px;
            color: #64748b;
        }

        @media (max-width: 700px) {

            body {
                padding: 20px;
            }

            .header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

            .container {
                width: 100%;
            }

        }

    </style>

</head>

<body>

<div class="container">

    <div class="header">

        <div>
            <h2>Registered Users</h2>
            <p>Manage passport application records</p>
        </div>

        <a href="index.jsp" class="home-btn">
            &#8962; Home
        </a>

    </div>


    <div class="table-container">

        <table>

            <thead>

                <tr>

                    <th>Sl.No</th>
                    <th>Full Name</th>
                    <th>Email</th>
                    <th>Phone No</th>
                    <th>Date of Birth</th>
                    <th>Gender</th>
                    <th>Passport No</th>
                    <th>City</th>
                    <th>Action</th>

                </tr>

            </thead>

            <tbody>

                <c:forEach items="${dtos}" var="dto">

                    <tr>

                        <td>${dto.getId()}</td>

                        <td>${dto.getFullName()}</td>

                        <td>${dto.getEmail()}</td>

                        <td>${dto.getPhone()}</td>

                        <td>${dto.getDateOfBirth()}</td>

                        <td>${dto.getGender()}</td>

                        <td>${dto.getPassportNumber()}</td>

                        <td>${dto.getCity()}</td>

                        <td>

                            <div class="action-container">

                                <a href="getUser?id=${dto.getId()}"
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

                </c:forEach>

            </tbody>

        </table>

    </div>

</div>

</body>

</html>