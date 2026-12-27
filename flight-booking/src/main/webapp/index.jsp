<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>SkyPass - Book Flights</title>
</head>
<body>
    <h1>SkyPass Airways</h1>
    <p>Search and book domestic flights across major cities.</p>

    <form action="searchFlights" method="POST">
        <label for="fromCity">From City:</label><br>
        <input type="text" id="fromCity" name="departureCity" placeholder="e.g., Delhi" required>
        <br><br>

        <label for="toCity">To City:</label><br>
        <input type="text" id="toCity" name="destinationCity" placeholder="e.g., Bengaluru" required>
        <br><br>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FlyEasy | Flight Booking</title>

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
            color: #0284c7;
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
            color: #0284c7;
        }

        .signup-btn {
            background: #0284c7;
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
            background: linear-gradient(135deg, #e0f2fe, #f8fafc);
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
            color: #0284c7;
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
            background: #0284c7;
            color: white;
            padding: 14px 25px;
            border-radius: 7px;
            font-weight: bold;
        }

        .secondary-btn {
            text-decoration: none;
            background: white;
            color: #0284c7;
            padding: 14px 25px;
            border-radius: 7px;
            border: 1px solid #bae6fd;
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

        .search-section {
            padding: 60px 8%;
            background: white;
            text-align: center;
        }

        .search-section h2 {
            font-size: 32px;
            margin-bottom: 10px;
        }

        .search-description {
            color: #64748b;
            margin-bottom: 30px;
        }

        .search-box {
            max-width: 1000px;
            margin: auto;
            padding: 25px;
            display: flex;
            gap: 15px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.06);
        }

        .search-field {
            flex: 1;
            text-align: left;
        }

        .search-field label {
            display: block;
            margin-bottom: 7px;
            font-size: 14px;
            font-weight: bold;
            color: #475569;
        }

        .search-field input,
        .search-field select {
            width: 100%;
            padding: 11px;
            border: 1px solid #cbd5e1;
            border-radius: 6px;
        }

        .search-btn {
            align-self: end;
            padding: 12px 22px;
            border: none;
            border-radius: 6px;
            background: #0284c7;
            color: white;
            font-weight: bold;
            cursor: pointer;
        }

        .features {
            padding: 70px 8%;
            text-align: center;
        }

        .features h2 {
            font-size: 35px;
            margin-bottom: 10px;
        }

        .section-description {
            color: #64748b;
            margin-bottom: 40px;
        }

        .feature-container {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .feature-card {
            width: 280px;
            padding: 30px 25px;
            background: white;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.06);
        }

        .feature-card h3 {
            margin-bottom: 12px;
        }

        .feature-card p {
            color: #64748b;
            line-height: 1.6;
        }

        .cta {
            margin: 30px 8% 70px;
            padding: 55px 30px;
            text-align: center;
            border-radius: 18px;
            background: linear-gradient(135deg, #0369a1, #0284c7);
            color: white;
        }

        .cta h2 {
            font-size: 35px;
            margin-bottom: 15px;
        }

        .cta p {
            margin-bottom: 25px;
            color: #e0f2fe;
        }

        .cta a {
            display: inline-block;
            text-decoration: none;
            background: white;
            color: #0284c7;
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

            .search-box {
                flex-direction: column;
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
        FlyEasy
    </div>

    <div class="nav-links">
        <a href="#">Home</a>
        <a href="#">Flights</a>
        <a href="#">My Bookings</a>
        <a href="#">Offers</a>
        <a href="signup.jsp" class="signup-btn">Sign Up</a>
        <a href="getAccounts" class="signup-btn">Get Accounts</a>
    </div>

</nav>


<section class="hero">

    <div class="hero-content">

        <h1>
            Explore The World,
            <span>One Flight Away.</span>
        </h1>

        <p>
            Search flights, compare available options and book your
            journey quickly with a simple and secure booking experience.
        </p>

        <div class="hero-buttons">

            <a href="#" class="primary-btn">
                Search Flights
            </a>

            <a href="signup.jsp" class="secondary-btn">
                Create Account
            </a>

        </div>

    </div>


    <div class="hero-image">

        <img src="https://images.unsplash.com/photo-1436491865332-7a61a109cc05?auto=format&fit=crop&w=1000&q=80" alt="Airplane flying above clouds">

    </div>

</section>


<section class="search-section">

    <h2>
        Find Your Flight
    </h2>

    <p class="search-description">
        Enter your journey details to find available flights.
    </p>


    <div class="search-box">

        <div class="search-field">

            <label for="from">
                From
            </label>

            <input type="text" id="from" placeholder="Departure city">

        </div>


        <div class="search-field">

            <label for="to">
                To
            </label>

            <input type="text" id="to" placeholder="Destination city">

        </div>


        <div class="search-field">

            <label for="departureDate">
                Departure
            </label>

            <input type="date" id="departureDate">

        </div>


        <div class="search-field">

            <label for="passengers">
                Passengers
            </label>

            <select id="passengers">

                <option value="1">
                    1 Passenger
                </option>

                <option value="2">
                    2 Passengers
                </option>

                <option value="3">
                    3 Passengers
                </option>

                <option value="4">
                    4 Passengers
                </option>

            </select>

        </div>


        <button type="button" class="search-btn">
            Search
        </button>

    </div>

</section>


<section class="features">

    <h2>
        Why Choose FlyEasy?
    </h2>

    <p class="section-description">
        Everything you need for a smooth flight booking experience.
    </p>


    <div class="feature-container">

        <div class="feature-card">

            <h3>
                Easy Search
            </h3>

            <p>
                Search available flights using your destination,
                travel date and passenger details.
            </p>

        </div>


        <div class="feature-card">

            <h3>
                Flexible Options
            </h3>

            <p>
                Compare flight schedules and choose an option
                that fits your travel plans.
            </p>

        </div>


        <div class="feature-card">

            <h3>
                Secure Booking
            </h3>

            <p>
                Manage your reservations and booking information
                through your personal account.
            </p>

        </div>

    </div>

</section>


<section class="cta">

    <h2>
        Ready to Plan Your Next Trip?
    </h2>

    <p>
        Create an account and start searching for flights.
    </p>

    <a href="signup.jsp">
        Get Started
    </a>

</section>


<footer>

    <p>
        &copy; 2026 FlyEasy. All rights reserved.
    </p>

</footer>

</body>

</html>
        <label for="travelClass">Travel Class:</label><br>
        <select id="travelClass" name="seatingClass">
            <option value="Economy">Economy Class</option>
            <option value="Premium">Premium Economy</option>
            <option value="Business">Business Class</option>
        </select>
        <br><br>

        <button type="submit">Search Available Flights</button>
    </form>
</body>
</html>
