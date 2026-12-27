<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CoolBreeze | Electric Fan System</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: Arial, sans-serif;
            color: #1e293b;
            background: #f8fafc;
        }

        nav {
            height: 72px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 8%;
            background: white;
            border-bottom: 1px solid #e2e8f0;
        }

        .logo {
            font-size: 27px;
            font-weight: bold;
            color: #0891b2;
        }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 28px;
        }

        .nav-links a {
            text-decoration: none;
            color: #334155;
            font-weight: 500;
        }

        .nav-links a:hover {
            color: #0891b2;
        }

        .signup-btn {
            background: #0891b2;
            color: white !important;
            padding: 11px 20px;
            border-radius: 7px;
        }

        .hero {
            min-height: 570px;
            padding: 70px 8%;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 50px;
            background: linear-gradient(135deg, #ecfeff, #f8fafc);
        }

        .hero-content {
            max-width: 570px;
        }

        .hero-content h1 {
            font-size: 52px;
            line-height: 1.15;
            margin-bottom: 20px;
        }

        .hero-content h1 span {
            color: #0891b2;
        }

        .hero-content p {
            color: #64748b;
            font-size: 18px;
            line-height: 1.7;
            margin-bottom: 30px;
        }

        .hero-buttons {
            display: flex;
            gap: 15px;
        }

        .primary-btn {
            text-decoration: none;
            background: #0891b2;
            color: white;
            padding: 14px 25px;
            border-radius: 7px;
            font-weight: bold;
        }

        .secondary-btn {
            text-decoration: none;
            background: white;
            color: #0891b2;
            padding: 14px 25px;
            border-radius: 7px;
            border: 1px solid #a5f3fc;
            font-weight: bold;
        }

        .hero-image {
            width: 48%;
        }

        .hero-image img {
            width: 100%;
            height: 370px;
            object-fit: cover;
            border-radius: 18px;
            box-shadow: 0 20px 45px rgba(0, 0, 0, 0.15);
        }

        .products {
            padding: 70px 8%;
            text-align: center;
        }

        .products h2 {
            font-size: 35px;
            margin-bottom: 10px;
        }

        .section-description {
            color: #64748b;
            margin-bottom: 40px;
        }

        .product-container {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .product-card {
            width: 280px;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            text-align: left;
            border: 1px solid #e2e8f0;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.06);
        }

        .product-image {
            width: 100%;
            height: 230px;
            object-fit: cover;
        }

        .product-content {
            padding: 20px;
        }

        .product-content h3 {
            margin-bottom: 8px;
        }

        .product-content p {
            color: #64748b;
            line-height: 1.5;
            margin-bottom: 12px;
        }

        .price {
            color: #0891b2;
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .view-btn {
            display: inline-block;
            text-decoration: none;
            background: #0891b2;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: bold;
        }

        .features {
            background: #164e63;
            color: white;
            padding: 55px 8%;
            display: flex;
            justify-content: center;
            gap: 70px;
            text-align: center;
        }

        .feature {
            max-width: 220px;
        }

        .feature h3 {
            margin-bottom: 10px;
        }

        .feature p {
            color: #a5f3fc;
            line-height: 1.5;
        }

        .cta {
            margin: 70px 8%;
            padding: 55px 30px;
            text-align: center;
            border-radius: 18px;
            background: linear-gradient(135deg, #0891b2, #06b6d4);
            color: white;
        }

        .cta h2 {
            font-size: 35px;
            margin-bottom: 15px;
        }

        .cta p {
            margin-bottom: 25px;
            color: #cffafe;
        }

        .cta a {
            display: inline-block;
            text-decoration: none;
            background: white;
            color: #0891b2;
            padding: 13px 25px;
            border-radius: 7px;
            font-weight: bold;
        }

        footer {
            background: #0f172a;
            color: #cbd5e1;
            text-align: center;
            padding: 25px;
        }

        @media (max-width: 850px) {
            .hero {
                flex-direction: column;
                text-align: center;
            }

            .hero-image {
                width: 100%;
            }

            .hero-buttons {
                justify-content: center;
            }

            .features {
                flex-wrap: wrap;
                gap: 30px;
            }

            .nav-links a:not(.signup-btn) {
                display: none;
            }
        }
    </style>
</head>

<body>

<nav>

    <div class="logo">
        CoolBreeze
    </div>

    <div class="nav-links">
        <a href="#">Home</a>
        <a href="#">Fans</a>
        <a href="#">Products</a>
        <a href="#">Orders</a>
        <a href="signup.jsp" class="signup-btn">Sign Up</a>
        <a href="getAccounts" class="signup-btn">Get Accounts</a>
    </div>

</nav>


<section class="hero">

    <div class="hero-content">

        <h1>
            Powerful Air.
            <span>Better Comfort.</span>
        </h1>

        <p>
            Explore efficient electric fans designed to keep your
            home and workspace cool, comfortable and energy efficient.
        </p>

        <div class="hero-buttons">

            <a href="#" class="primary-btn">
                Explore Fans
            </a>

            <a href="signup.jsp" class="secondary-btn">
                Create Account
            </a>

        </div>

    </div>


    <div class="hero-image">

        <img src="https://images.unsplash.com/photo-1585338107529-13afc5f02586?auto=format&fit=crop&w=1000&q=80" alt="Electric fan">

    </div>

</section>


<section class="products">

    <h2>
        Popular Fans
    </h2>

    <p class="section-description">
        Choose the right fan for your home or workspace.
    </p>


    <div class="product-container">

        <div class="product-card">

            <img class="product-image" src="https://images.unsplash.com/photo-1591293836027-e05b48473b67?auto=format&fit=crop&w=700&q=80" alt="Table fan">

            <div class="product-content">

                <h3>
                    Table Fan
                </h3>

                <p>
                    Compact and efficient fan suitable for
                    bedrooms, study rooms and offices.
                </p>

                <div class="price">
                    ₹2,499
                </div>

                <a href="#" class="view-btn">
                    View Details
                </a>

            </div>

        </div>


        <div class="product-card">

            <img class="product-image" src="https://images.unsplash.com/photo-1620395640406-1d7b9f1d1c1e?auto=format&fit=crop&w=700&q=80" alt="Ceiling fan">

            <div class="product-content">

                <h3>
                    Ceiling Fan
                </h3>

                <p>
                    High-performance ceiling fan designed
                    for powerful airflow and low energy usage.
                </p>

                <div class="price">
                    ₹3,999
                </div>

                <a href="#" class="view-btn">
                    View Details
                </a>

            </div>

        </div>


        <div class="product-card">

            <img class="product-image" src="https://images.unsplash.com/photo-1558317374-067fb5f30001?auto=format&fit=crop&w=700&q=80" alt="Tower fan">

            <div class="product-content">

                <h3>
                    Tower Fan
                </h3>

                <p>
                    Modern tower design with multiple speed
                    settings for convenient cooling.
                </p>

                <div class="price">
                    ₹5,499
                </div>

                <a href="#" class="view-btn">
                    View Details
                </a>

            </div>

        </div>

    </div>

</section>


<section class="features">

    <div class="feature">

        <h3>
            Energy Efficient
        </h3>

        <p>
            Designed to provide effective cooling while
            keeping electricity consumption under control.
        </p>

    </div>


    <div class="feature">

        <h3>
            Multiple Models
        </h3>

        <p>
            Choose from table, ceiling, tower and other
            fan models based on your requirements.
        </p>

    </div>


    <div class="feature">

        <h3>
            Easy Ordering
        </h3>

        <p>
            Browse products, select your preferred fan
            and manage your orders conveniently.
        </p>

    </div>

</section>


<section class="cta">

    <h2>
        Find The Right Fan For You
    </h2>

    <p>
        Create an account and explore our range of electric fans.
    </p>

    <a href="signup.jsp">
        Get Started
    </a>

</section>


<footer>

    <p>
        &copy; 2026 CoolBreeze. All rights reserved.
    </p>

</footer>

</body>

</html>