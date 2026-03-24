<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>LearnFlow - Online Learning Platform</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <style>
        /* Reset and Base Styles */
        :root {
            --primary-color: #2563eb; /* Blue 600 */
            --secondary-color: #1e40af; /* Blue 800 */
            --accent-color: #f59e0b; /* Amber 500 */
            --text-dark: #1f2937; /* Gray 800 */
            --text-light: #6b7280; /* Gray 500 */
            --bg-light: #f9fafb; /* Gray 50 */
            --white: #ffffff;
        }
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: var(--white);
            color: var(--text-dark);
            line-height: 1.6;
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        ul {
            list-style: none;
        }

        /* Utility Classes */
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .btn {
            display: inline-block;
            padding: 12px 24px;
            border-radius: 6px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .btn-primary {
            background-color: var(--primary-color);
            color: var(--white);
            border: 2px solid var(--primary-color);
        }

        .btn-primary:hover {
            background-color: var(--secondary-color);
            border-color: var(--secondary-color);
        }

        .btn-outline {
            background-color: transparent;
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
        }

        .btn-outline:hover {
            background-color: var(--primary-color);
            color: var(--white);
        }

        .section-title {
            text-align: center;
            font-size: 2.5rem;
            color: var(--text-dark);
            margin-bottom: 3rem;
        }

        .section-subtitle {
            text-align: center;
            color: var(--primary-color);
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 0.5rem;
        }

        /* Header / Navbar */
        header {
            background-color: var(--white);
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 80px;
        }

        .logo {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--primary-color);
        }

        .nav-links {
            display: flex;
            gap: 30px;
        }

        .nav-links a {
            font-weight: 500;
            color: var(--text-dark);
            transition: color 0.3s;
        }

        .nav-links a:hover {
            color: var(--primary-color);
        }

        /* Hero Section */
        .hero {
            padding: 80px 0;
            background: linear-gradient(to right, #eff6ff, #ffffff);
            overflow: hidden;
        }

        .hero-wrapper {
            display: flex;
            align-items: center;
            gap: 50px;
        }

        .hero-content {
            flex: 1;
        }

        .hero-title {
            font-size: 3.5rem;
            font-weight: 800;
            line-height: 1.2;
            margin-bottom: 20px;
            color: var(--text-dark);
        }

        .hero-text {
            font-size: 1.1rem;
            color: var(--text-light);
            margin-bottom: 30px;
        }

        .hero-buttons {
            display: flex;
            gap: 15px;
        }

        .hero-image {
            flex: 1;
            position: relative;
        }

        .hero-image img {
            width: 100%;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            transition: transform 0.3s ease;
        }

        .hero-image img:hover {
            transform: scale(1.02);
        }

        /* Stats Section */
        .stats {
            padding: 60px 0;
            background-image: url('images/stats.png');
            background-size: cover;
            background-position: center;
            position: relative;
        }

        .stats::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(37, 99, 235, 0.9); /* Primary color overlay */
        }

        .stats-grid {
            position: relative;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
            text-align: center;
            color: var(--white);
        }

        .stat-item h3 {
            font-size: 3rem;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .stat-item p {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* How to Learn / Features */
        .features {
            padding: 100px 0;
            background-color: var(--white);
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 40px;
        }

        .feature-card {
            padding: 30px;
            background: var(--bg-light);
            border-radius: 12px;
            transition: transform 0.3s ease;
            text-align: center;
            border: 1px solid #e5e7eb;
        }

        .feature-card:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 30px rgba(0,0,0,0.05);
            border-color: var(--primary-color);
        }

        .feature-icon {
            font-size: 2.5rem;
            margin-bottom: 20px;
            display: inline-block;
            padding: 15px;
            background-color: #dbeafe;
            color: var(--primary-color);
            border-radius: 50%;
        }

        /* Services & Monetize */
        .services {
            padding: 100px 0;
            background-color: #f8fafc;
        }

        .services-container {
            display: flex;
            align-items: center;
            gap: 60px;
        }

        .services-image {
            flex: 1;
        }

        .services-image img {
            width: 100%;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .services-content {
            flex: 1;
        }

        .service-list {
            margin-top: 30px;
        }

        .service-item {
            display: flex;
            align-items: flex-start;
            margin-bottom: 20px;
        }

        .check-icon {
            color: var(--primary-color);
            margin-right: 15px;
            font-size: 1.2rem;
            font-weight: bold;
            background: #dbeafe;
            width: 24px;
            height: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            border-radius: 50%;
        }

        /* Benefits */
        .benefits {
            padding: 100px 0;
            background-color: var(--white);
        }

        .benefits-container {
            display: flex;
            flex-direction: row-reverse; /* Image on right */
            align-items: center;
            gap: 60px;
        }

        .benefits-image {
            flex: 1;
        }

        .benefits-image img {
            width: 100%;
            border-radius: 12px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        }

        .benefits-content {
            flex: 1;
        }

        /* Reviews */
        .reviews {
            padding: 100px 0;
            background-color: var(--bg-light);
        }

        .review-card {
            background: var(--white);
            padding: 50px;
            border-radius: 12px;
            max-width: 800px;
            margin: 0 auto;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            position: relative;
        }

        .review-card::before {
            content: '"';
            font-size: 5rem;
            color: #dbeafe;
            position: absolute;
            top: 20px;
            left: 40px;
            font-family: serif;
        }

        .review-text {
            font-size: 1.3rem;
            font-style: italic;
            color: var(--text-dark);
            margin-bottom: 30px;
            position: relative;
            z-index: 1;
        }

        .reviewer {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .reviewer img {
            width: 70px;
            height: 70px;
            border-radius: 50%;
            object-fit: cover;
            border: 3px solid var(--primary-color);
        }

        .reviewer-info h4 {
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 2px;
        }

        .reviewer-info p {
            font-size: 0.9rem;
            color: var(--text-light);
        }

        /* Footer */
        footer {
            background-color: #111827;
            color: #d1d5db;
            padding: 80px 0 30px;
        }

        .footer-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 40px;
            margin-bottom: 60px;
        }

        .footer-col h4 {
            font-size: 1.3rem;
            margin-bottom: 25px;
            color: var(--white);
            font-weight: 700;
        }

        .footer-col ul li {
            margin-bottom: 12px;
        }

        .footer-col ul li a {
            color: #9ca3af;
            transition: color 0.3s;
        }

        .footer-col ul li a:hover {
            color: var(--white);
            padding-left: 5px;
        }

        .copyright {
            text-align: center;
            padding-top: 30px;
            border-top: 1px solid #374151;
            color: #9ca3af;
            font-size: 0.9rem;
        }

        /* Responsive */
        @media (max-width: 900px) {
            .navbar {
                flex-direction: column;
                height: auto;
                padding: 20px 0;
            }
            .nav-links {
                margin-top: 20px;
                flex-wrap: wrap;
                justify-content: center;
            }
            .hero-wrapper, .services-container, .benefits-container {
                flex-direction: column;
                text-align: center;
            }
            .hero-content {
                padding-right: 0;
                margin-bottom: 40px;
            }
            .hero-buttons {
                justify-content: center;
            }
            .section-title {
                font-size: 2rem;
            }
            .hero-title {
                font-size: 2.5rem;
            }
            .service-item {
                text-align: left;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        
        <!-- Header -->
        <header>
            <div class="container navbar">
                <a href="Home.aspx" class="logo">LearnFlow.</a>
                <ul class="nav-links">
                    <li><a href="Home.aspx">Home</a></li>
                    <li><a href="Courses.aspx">Courses</a></li>
                    <li><a href="Offer.aspx">Offer</a></li>
                    <li><a href="Service.aspx">Service</a></li>
                    <li><a href="About.aspx">About</a></li>
                    <li><a href="Contact.aspx">Contact</a></li>
                </ul>
            </div>
        </header>

        <!-- Hero Section -->
        <section class="hero">
            <div class="container">
                <div class="hero-wrapper">
                    <div class="hero-content">
                        <h1 class="hero-title">Unlock Your Potential with Online Learning</h1>
                        <p class="hero-text">Discover a world of knowledge with our expert-led courses. Learn new skills, advance your career, and achieve your goals from anywhere.</p>
                        <div class="hero-buttons">
                            <a href="Courses.aspx" class="btn btn-primary">Start Learning</a>
                            <a href="About.aspx" class="btn btn-outline">Learn More</a>
                        </div>
                    </div>
                    <div class="hero-image">
                        <img src="images/hero_final.png" alt="Indian students learning" />
                    </div>
                </div>
            </div>
        </section>

        <!-- Stats Section -->
        <section class="stats">
            <div class="container stats-grid">
                <div class="stat-item">
                    <h3>15,000+</h3>
                    <p>Learners Enrolled</p>
                </div>
                <div class="stat-item">
                    <h3>500+</h3>
                    <p>Expert Instructors</p>
                </div>
                <div class="stat-item">
                    <h3>1,200+</h3>
                    <p>Quality Courses</p>
                </div>
                <div class="stat-item">
                    <h3>4.9/5</h3>
                    <p>Average Rating</p>
                </div>
            </div>
        </section>

        <!-- Features / How to Learn -->
        <section class="features">
            <div class="container">
                <p class="section-subtitle">How It Works</p>
                <h2 class="section-title">Start Your Journey in 3 Steps</h2>
                <div class="features-grid">
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-search"></i></div>
                        <h3>Find Your Course</h3>
                        <p>Browse through our extensive catalog of courses in programming, design, marketing, and more.</p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-laptop"></i></div>
                        <h3>Learn Online</h3>
                        <p>Access high-quality video lectures, downloadable resources, and quizzes at your own pace.</p>
                    </div>
                    <div class="feature-card">
                        <div class="feature-icon"><i class="fas fa-award"></i></div>
                        <h3>Get Certified</h3>
                        <p>Complete the course and earn a verified certificate to validte your new skills and boost your career.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- Services Section -->
        <section class="services">
            <div class="container services-container">
                <div class="services-image">
                    <img src="images/services_item.png" alt="Collaborative Learning" />
                </div>
                <div class="services-content">
                    <p class="section-subtitle">Our Services</p>
                    <h2 class="section-title">Buy & Sell Professional Services</h2>
                    <p style="margin-bottom:20px; color:var(--text-light);">Not just learning. Connect with experts to get your projects done, or offer your own skills to the world market.</p>
                    <div class="service-list">
                        <div class="service-item">
                            <span class="check-icon">✓</span>
                            <div>
                                <h4>Find Experts</h4>
                                <p>Hire top freelancers for your programming, design, writing, and business needs.</p>
                            </div>
                        </div>
                        <div class="service-item">
                            <span class="check-icon">✓</span>
                            <div>
                                <h4>Sell Your Skills</h4>
                                <p>Join our community of freelancers and monetize your newly acquired expertise.</p>
                            </div>
                        </div>
                    </div>
                    <a href="Service.aspx" class="btn btn-primary" style="margin-top:10px;">Explore Services</a>
                </div>
            </div>
        </section>

        <!-- Benefits Section -->
        <section class="benefits">
            <div class="container benefits-container">
                <div class="benefits-image">
                     <img src="images/benefits_item.png" alt="Indian Classroom Success" />
                </div>
                <div class="benefits-content">
                    <p class="section-subtitle">Why Choose Us</p>
                    <h2 class="section-title">Benefits of Learning with Us</h2>
                    <div class="service-list">
                        <div class="service-item">
                            <span class="check-icon">✓</span>
                            <div>
                                <h4>Flexible Schedule</h4>
                                <p>Learn at your own pace, anytime, anywhere. Your education adapts to your life.</p>
                            </div>
                        </div>
                        <div class="service-item">
                            <span class="check-icon">✓</span>
                            <div>
                                <h4>Expert Instructors</h4>
                                <p>Learn from industry leaders, university professors, and working professionals.</p>
                            </div>
                        </div>
                        <div class="service-item">
                            <span class="check-icon">✓</span>
                            <div>
                                <h4>Interactive Learning</h4>
                                <p>Engage with dynamic content, quizzes, hands-on projects, and community support.</p>
                            </div>
                        </div>
                        <div class="service-item">
                            <span class="check-icon">✓</span>
                            <div>
                                <h4>Affordable Pricing</h4>
                                <p>Access premium quality education that provides high value without breaking the bank.</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Reviews Section -->
        <section class="reviews">
            <div class="container">
                <p class="section-subtitle">Testimonials</p>
                <h2 class="section-title">What Our Students Say</h2>
                <div class="review-card">
                    <p class="review-text">"This platform transformed my career. The courses are practical, up-to-date, and the instructors are amazing. I landed my dream job as a Full Stack Developer just weeks after completing the certification track!"</p>
                    <div class="reviewer">
                        <img src="images/neha_final.png" alt="Neha Gupta" />
                        <div class="reviewer-info">
                            <h4>Neha Gupta</h4>
                            <p>Software Developer</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer>
            <div class="container">
                <div class="footer-grid">
                    <div class="footer-col">
                        <h4>LearnFlow.</h4>
                        <p>Empowering learners worldwide to achieve their dreams through quality online education.</p>
                    </div>
                    <div class="footer-col">
                        <h4>Quick Links</h4>
                        <ul>
                            <li><a href="Home.aspx">Home</a></li>
                            <li><a href="Courses.aspx">Courses</a></li>
                            <li><a href="Offer.aspx">Offer</a></li>
                            <li><a href="Service.aspx">Service</a></li>
                            <li><a href="About.aspx">About Us</a></li>
                        </ul>
                    </div>
                    <div class="footer-col">
                        <h4>Support</h4>
                        <ul>
                            <li><a href="#">Help Center</a></li>
                            <li><a href="#">Terms of Service</a></li>
                            <li><a href="#">Privacy Policy</a></li>
                            <li><a href="#">FAQ</a></li>
                        </ul>
                    </div>
                    <div class="footer-col">
                        <h4>Contact</h4>
                        <ul>
                            <li>sujen12learnflow@gmail.com</li>
                            <li>93285 92154</li>
                            <li>Junagadh City</li>
                        </ul>
                    </div>
                </div>
                <div class="copyright">
                    <p>&copy; 2026 LearnFlow. All rights reserved.</p>
                </div>
            </div>
        </footer>

    </form>
</body>
</html>
