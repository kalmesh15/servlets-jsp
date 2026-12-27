<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="kd" %>

<!DOCTYPE html>
<html lang="en">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>FanZone | Customer Accounts</title>

    <style>

        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            padding: 40px;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: #f0f9ff;
            color: #0f172a;
        }

        .container {
            width: 95%;
            max-width: 1250px;
            margin: auto;
        }

        /* Header */

        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
        }

        .title-section h2 {
            margin: 0;
            font-size: 28px;
            color: #0c4a6e;
        }

        .title-section p {
            margin-top: 7px;
            color: #64748b;
            font-size: 14px;
        }

        .home-btn {
            display: inline-flex;
            align-items: center;
            gap: 7px;
            text-decoration: none;
            background: #0284c7;
            color: white;
            padding: 11px 18px;
            border-radius: 7px;
            font-size: 14px;
            font-weight: 600;
            transition: 0.2s;
        }

        .home-btn:hover {
            background: #0369a1;
        }

        /* Table Card */

        .table-container {
            background: white;
            padding: 25px;
            border-radius: 14px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
            border: 1px solid #e0f2fe;
            overflow-x: auto;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 1050px;
        }

        th {
            background: #0284c7;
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
            padding: 14px 12px;
            text-align: center;
            border-bottom: 1px solid #e2e8f0;
            font-size: 14px;
            color: #334155;
        }

        tbody tr {
            transition: 0.2s;
        }

        tbody tr:hover {
            background: #f0f9ff;
        }

        /* Fan Type */

        .fan-type {
            display: inline-block;
            background: #e0f2fe;
            color: #0369a1;
            padding: 5px 11px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
        }

        /* Quantity */

        .quantity {
            font-weight: 600;
            color: #0c4a6e;
        }

        /* Action Buttons */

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

        /* Responsive */

        @media (max-width: 700px) {

            body {
                padding: 20px;
            }

            .container {
                width: 100%;
            }

            .header {
                flex-direction: column;
                align-items: flex-start;
                gap: 15px;
            }

        }

    </style>

</head>

<body>

<div class="container">

    <div class="header">

        <div class="title-section">

            <h2>Fan System Accounts</h2>

            <p>
                Manage customer details and fan purchase information
            </p>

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
                    <th>Fan Type</th>
                    <th>Quantity</th>
                    <th>Address</th>
                    <th>City</th>
                    <th>Action</th>

                </tr>

            </thead>


            <tbody>

                <kd:forEach items="${dtos}" var="dto">

                    <tr>

                        <td>
                            ${dto.getId()}
                        </td>

                        <td>
                            ${dto.getFullName()}
                        </td>

                        <td>
                            ${dto.getEmail()}
                        </td>

                        <td>
                            ${dto.getPhone()}
                        </td>

                        <td>
                            <span class="fan-type">
                                ${dto.getFanType()}
                            </span>
                        </td>

                        <td>
                            <span class="quantity">
                                ${dto.getQuantity()}
                            </span>
                        </td>

                        <td>
                            ${dto.getAddress()}
                        </td>

                        <td>
                            ${dto.getCity()}
                        </td>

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

</div>

</body>

</html>