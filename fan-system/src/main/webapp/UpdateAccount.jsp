<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="kd" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CoolBreeze | Update</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #ecfeff, #cffafe);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 30px;
        }

        .signup-container {
            width: 470px;
            background: white;
            padding: 35px;
            border-radius: 14px;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.12);
        }

        .logo {
            text-align: center;
            color: #0891b2;
            font-size: 28px;
            font-weight: bold;
            margin-bottom: 8px;
        }

        h1 {
            text-align: center;
            font-size: 25px;
            margin-bottom: 8px;
            color: #1e293b;
        }

        .subtitle {
            text-align: center;
            color: #64748b;
            margin-bottom: 28px;
        }

        .form-group {
            margin-bottom: 17px;
        }

        label {
            display: block;
            margin-bottom: 7px;
            font-weight: 600;
            color: #334155;
        }

        input,
        select {
            width: 100%;
            padding: 12px;
            border: 1px solid #cbd5e1;
            border-radius: 7px;
            font-size: 15px;
        }

        input:focus,
        select:focus {
            outline: none;
            border-color: #0891b2;
        }

        .submit-btn {
            width: 100%;
            padding: 13px;
            margin-top: 8px;
            border: none;
            border-radius: 7px;
            background: #0891b2;
            color: white;
            font-size: 16px;
            font-weight: bold;
            cursor: pointer;
        }

        .submit-btn:hover {
            background: #0e7490;
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
            color: #64748b;
        }

        .login-link a {
            color: #0891b2;
            text-decoration: none;
            font-weight: bold;
        }
    </style>
</head>

<body>

<div class="signup-container">

    <div class="logo">
        CoolBreeze
    </div>

    <h1>
        Update Your Account
    </h1>

    <p class="subtitle">
        Register to explore and purchase electric fans
    </p>

    <form action="updateUser" method="post">
            <input type="hidden" id="id" name="id" value="${userDto.getId()}" required>

        <div class="form-group">
            <label for="fullName">Full Name</label>
            <input type="text" id="fullName" name="fullName" value="${userDto.getFullName()}" placeholder="Enter your full name" required>
        </div>

        <div class="form-group">
            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" value="${userDto.getEmail()}" placeholder="Enter your email address" required>
        </div>

        <div class="form-group">
            <label for="phone">Phone Number</label>
            <input type="tel" id="phone" name="phone" value="${userDto.getPhone()}" placeholder="Enter your phone number" required>
        </div>



        <div class="form-group">
            <label for="fanType">Preferred Fan Type</label>
            <select id="fanType" name="fanType" value="${userDto.getFanType()}" required>

                <option value="CEILING">Ceiling Fan</option>
                <option value="TABLE">Table Fan</option>
                <option value="TOWER">Tower Fan</option>
                <option value="WALL">Wall Mounted Fan</option>
                <option value="PEDESTAL">Pedestal Fan</option>
            </select>
        </div>

        <div class="form-group">
            <label for="quantity">Preferred Quantity</label>
            <input type="number" id="quantity" name="quantity" min="1" value="${userDto.getQuantity()}" placeholder="Enter quantity" required>
        </div>

        <div class="form-group">
            <label for="city">City</label>
            <input type="text" id="city" name="city" value="${userDto.getCity()}" placeholder="Enter your city" required>
        </div>

        <div class="form-group">
            <label for="address">Delivery Address</label>
            <input type="text" id="address" name="address" value="${userDto.getAddress()}" placeholder="Enter your delivery address" required>
        </div>

        <button type="submit" class="submit-btn">
            Update Account
        </button>

    </form>

    <p class="login-link">
        Back to Home
        <a href="index.jsp">Home</a>
    </p>

</div>

</body>

</html>