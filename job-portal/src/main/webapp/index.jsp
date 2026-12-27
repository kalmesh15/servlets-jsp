<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>JobConnect | Find Your Next Opportunity</title>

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
            color: #2563eb;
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
            color: #2563eb;
        }

        .signup-btn {
            background: #2563eb;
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
            background: linear-gradient(135deg, #eff6ff, #f8fafc);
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
            color: #2563eb;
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
            background: #2563eb;
            color: white;
            padding: 14px 25px;
            border-radius: 7px;
            font-weight: bold;
        }

        .secondary-btn {
            text-decoration: none;
            background: white;
            color: #2563eb;
            padding: 14px 25px;
            border-radius: 7px;
            border: 1px solid #bfdbfe;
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
            padding: 55px 8%;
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
            background: #2563eb;
            color: white;
            font-weight: bold;
            cursor: pointer;
        }

        .jobs {
            padding: 70px 8%;
            text-align: center;
        }

        .jobs h2 {
            font-size: 35px;
            margin-bottom: 10px;
        }

        .section-description {
            color: #64748b;
            margin-bottom: 40px;
        }

        .job-container {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
        }

        .job-card {
            width: 300px;
            padding: 25px;
            background: white;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            text-align: left;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.06);
        }

        .company {
            color: #64748b;
            margin: 8px 0;
        }

        .job-info {
            color: #64748b;
            line-height: 1.6;
            margin-bottom: 18px;
        }

        .apply-btn {
            display: inline-block;
            text-decoration: none;
            background: #2563eb;
            color: white;
            padding: 10px 18px;
            border-radius: 6px;
            font-weight: bold;
        }

        .features {
            background: #172554;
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
            color: #bfdbfe;
            line-height: 1.5;
        }

        .cta {
            margin: 70px 8%;
            padding: 55px 30px;
            text-align: center;
            border-radius: 18px;
            background: linear-gradient(135deg, #1d4ed8, #3b82f6);
            color: white;
        }

        .cta h2 {
            font-size: 35px;
            margin-bottom: 15px;
        }

        .cta p {
            margin-bottom: 25px;
            color: #dbeafe;
        }

        .cta a {
            display: inline-block;
            text-decoration: none;
            background: white;
            color: #2563eb;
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
        JobConnect
    </div>

    <div class="nav-links">
        <a href="#">Home</a>
        <a href="#">Find Jobs</a>
        <a href="#">Companies</a>
        <a href="#">My Applications</a>
        <a href="signup.jsp" class="signup-btn">Sign Up</a>
        <a href="getAccounts" class="signup-btn">Get accounts</a>
    </div>

</nav>


<section class="hero">

    <div class="hero-content">

        <h1>
            Find The Right Job,
            <span>Build Your Career.</span>
        </h1>

        <p>
            Discover job opportunities that match your skills,
            experience and career goals. Search, apply and manage
            your applications from one place.
        </p>

        <div class="hero-buttons">

            <a href="#" class="primary-btn">
                Find Jobs
            </a>

            <a href="signup.jsp" class="secondary-btn">
                Create Account
            </a>

        </div>

    </div>


    <div class="hero-image">

        <img src="https://images.unsplash.com/photo-1521737711867-e3b97375f902?auto=format&fit=crop&w=1000&q=80" alt="Professionals working together">

    </div>

</section>


<section class="search-section">

    <h2>
        Search For Your Next Job
    </h2>

    <p class="search-description">
        Find opportunities based on your skills and preferred location.
    </p>


    <div class="search-box">

        <div class="search-field">

            <label for="keyword">
                Job Title or Skill
            </label>

            <input type="text" id="keyword" placeholder="Java Developer">

        </div>


        <div class="search-field">

            <label for="location">
                Location
            </label>

            <input type="text" id="location" placeholder="Bangalore">

        </div>


        <div class="search-field">

            <label for="jobType">
                Job Type
            </label>

            <select id="jobType">

                <option value="">
                    Select type
                </option>

                <option value="FULL_TIME">
                    Full Time
                </option>

                <option value="PART_TIME">
                    Part Time
                </option>

                <option value="INTERNSHIP">
                    Internship
                </option>

            </select>

        </div>


        <button type="button" class="search-btn">
            Search
        </button>

    </div>

</section>


<section class="jobs">

    <h2>
        Featured Jobs
    </h2>

    <p class="section-description">
        Explore some of the latest opportunities available.
    </p>


    <div class="job-container">

        <div class="job-card">

            <h3>
                Java Backend Developer
            </h3>

            <p class="company">
                TechSolutions Pvt. Ltd.
            </p>

            <p class="job-info">
                Bangalore<br>
                Full Time<br>
                0-2 Years Experience
            </p>

            <a href="#" class="apply-btn">
                View Job
            </a>

        </div>


        <div class="job-card">

            <h3>
                Software Engineer
            </h3>

            <p class="company">
                Innovate Systems
            </p>

            <p class="job-info">
                Hyderabad<br>
                Full Time<br>
                1-3 Years Experience
            </p>

            <a href="#" class="apply-btn">
                View Job
            </a>

        </div>


        <div class="job-card">

            <h3>
                Java Developer Intern
            </h3>

            <p class="company">
                DigitalWorks
            </p>

            <p class="job-info">
                Pune<br>
                Internship<br>
                Freshers
            </p>

            <a href="#" class="apply-btn">
                View Job
            </a>

        </div>

    </div>

</section>


<section class="features">

    <div class="feature">

        <h3>
            Find Opportunities
        </h3>

        <p>
            Search thousands of jobs based on your skills and preferences.
        </p>

    </div>


    <div class="feature">

        <h3>
            Apply Easily
        </h3>

        <p>
            Submit applications and manage your job search from one place.
        </p>

    </div>


    <div class="feature">

        <h3>
            Build Your Career
        </h3>

        <p>
            Discover opportunities that help you grow professionally.
        </p>

    </div>

</section>


<section class="cta">

    <h2>
        Ready To Find Your Next Opportunity?
    </h2>

    <p>
        Create an account and start exploring jobs today.
    </p>

    <a href="signup.jsp">
        Get Started
    </a>

</section>


<footer>

    <p>
        &copy; 2026 JobConnect. All rights reserved.
    </p>

</footer>

</body>

</html>