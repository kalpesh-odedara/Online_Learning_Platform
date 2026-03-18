<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Courses.aspx.cs" Inherits="Courses" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Courses - LearnFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        /* Reusing Design System from Home.aspx */
        :root {
            --primary-color: #2563eb;
            --primary-dark: #1e40af;
            --secondary-color: #f59e0b;
            --text-dark: #111827;
            --text-light: #6b7280;
            --bg-light: #f9fafb;
            --card-bg: #ffffff;
            --white: #ffffff;
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1), 0 2px 4px -1px rgba(0, 0, 0, 0.06);
            --shadow-lg: 0 10px 15px -3px rgba(0, 0, 0, 0.1), 0 4px 6px -2px rgba(0, 0, 0, 0.05);
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Inter', sans-serif;
        }

        body {
            background-color: var(--bg-light);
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

        .container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* Header Styles */
        header {
            background-color: var(--white);
            box-shadow: var(--shadow);
            position: sticky;
            top: 0;
            z-index: 50;
        }

        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            height: 80px;
        }

        .logo {
            font-size: 1.75rem;
            font-weight: 800;
            color: var(--primary-color);
            letter-spacing: -0.5px;
        }

        .nav-links {
            display: flex;
            gap: 32px;
        }

        .nav-links a {
            font-weight: 500;
            color: var(--text-dark);
            transition: color 0.3s;
        }

        .nav-links a:hover,
        .nav-links a.active {
            color: var(--primary-color);
        }

        /* Course Page Specific Styles */
        .page-header {
            background: linear-gradient(135deg, #1e40af 0%, #3b82f6 100%);
            padding: 80px 0;
            text-align: center;
            color: white;
            margin-bottom: 60px;
        }

        .page-header h1 {
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 16px;
        }

        .page-header p {
            font-size: 1.25rem;
            opacity: 0.9;
            max-width: 600px;
            margin: 0 auto;
        }

        .courses-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
            gap: 40px;
            padding-bottom: 80px;
        }

        .course-card {
            background: var(--card-bg);
            border-radius: 16px;
            overflow: hidden;
            box-shadow: var(--shadow);
            border: 1px solid #e5e7eb;
            transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            display: flex;
            flex-direction: column;
        }

        .course-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lg);
            border-color: var(--primary-color);
        }

        .card-video {
            position: relative;
            padding-bottom: 56.25%; /* 16:9 Aspect Ratio */
            height: 0;
            overflow: hidden;
            background: black;
        }

        .card-video iframe {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            border: 0;
        }

        .card-body {
            padding: 24px;
            flex: 1;
            display: flex;
            flex-direction: column;
        }

        .card-tag {
            display: inline-block;
            padding: 4px 12px;
            background: #dbeafe;
            color: var(--primary-color);
            border-radius: 20px;
            font-size: 0.75rem;
            font-weight: 600;
            text-transform: uppercase;
            margin-bottom: 12px;
            width: fit-content;
        }

        .course-title {
            font-size: 1.25rem;
            font-weight: 700;
            color: var(--text-dark);
            margin-bottom: 8px;
        }

        .course-desc {
            font-size: 0.95rem;
            color: var(--text-light);
            margin-bottom: 16px;
            flex: 1;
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

        @media (max-width: 768px) {
            .navbar {
                flex-direction: column;
                height: auto;
                padding: 20px 0;
            }
            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
                margin-top: 20px;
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
                    <li><a href="Courses.aspx" class="active">Courses</a></li>
                    <li><a href="Offer.aspx">Offer</a></li>
                    <li><a href="Service.aspx">Service</a></li>
                    <li><a href="About.aspx">About</a></li>
                    <li><a href="Contact.aspx">Contact</a></li>
                </ul>
            </div>
        </header>

        <!-- Page Header -->
        <div class="page-header">
            <div class="container">
                <h1>Featured Courses</h1>
                <p>Start learning immediately with our free, high-quality video courses.</p>
            </div>
        </div>

        <!-- Courses Grid -->
        <div class="container courses-grid">
            
            <!-- Python -->
            <div class="course-card">
                <div class="card-video">
                   <iframe width="560" height="315" src="https://www.youtube.com/embed/UrsmFxEIp5k?si=09P6d1anvLS9rZ8D" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Programming</span>
                    <h3 class="course-title">Python for Beginners</h3>
                    <p class="course-desc">A complete introduction to Python 3 variables, loops, and OOP.</p>
                </div>
            </div>

            <!-- Java -->
            <div class="course-card">
                <div class="card-video">
                    <iframe src="https://www.youtube.com/embed/eIrMbAQSU34" title="Java Course" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Programming</span>
                    <h3 class="course-title">Java Masterclass</h3>
                    <p class="course-desc">Master Java from zero to hero with this comprehensive guide.</p>
                </div>
            </div>

            <!-- Full Stack -->
            <div class="course-card">
                <div class="card-video">
                    <iframe src="https://www.youtube.com/embed/HVjjoMvutj4" title="Full Stack Course" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Web Dev</span>
                    <h3 class="course-title">Full Stack Web Dev</h3>
                    <p class="course-desc">Building modern web applications with MERN stack.</p>
                </div>
            </div>

            <!-- Data Science -->
            <div class="course-card">
                <div class="card-video">
                    <iframe src="https://www.youtube.com/embed/ua-CiDNNj30" title="Data Science Course" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Data</span>
                    <h3 class="course-title">Data Science Fundamentals</h3>
                    <p class="course-desc">Introduction to Data Science using Python, Pandas, and NumPy.</p>
                </div>
            </div>

            <!-- Web Development -->
            <div class="course-card">
                <div class="card-video">
                    <iframe src="https://www.youtube.com/embed/zJSY8tbf_ys" title="Web Dev Course" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Web Dev</span>
                    <h3 class="course-title">Web Development</h3>
                    <p class="course-desc">HTML, CSS, and JavaScript for absolute beginners.</p>
                </div>
            </div>

            <!-- PHP -->
            <div class="course-card">
                <div class="card-video">
                    <iframe width="560" height="315" src="https://www.youtube.com/embed/z8gIVootnUQ?si=fkw-_lTsgXx72WZ_" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Backend</span>
                    <h3 class="course-title">PHP Programming</h3>
                    <p class="course-desc">Learn PHP server-side scripting from scratch.</p>
                </div>
            </div>

            <!-- SQL -->
            <div class="course-card">
                <div class="card-video">
                    <iframe src="https://www.youtube.com/embed/HXV3zeQKqGY" title="SQL Course" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Database</span>
                    <h3 class="course-title">SQL Complete Course</h3>
                    <p class="course-desc">Learn SQL Querying, Joins, and Database management.</p>
                </div>
            </div>

            <!-- DBMS -->
            <div class="course-card">
                <div class="card-video">
                    <iframe width="560" height="315" src="https://www.youtube.com/embed/dl00fOOYLOM?si=F3WnlZJO35Au5m7k" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Database</span>
                    <h3 class="course-title">DBMS Concepts</h3>
                    <p class="course-desc">Database Management Systems, Normalization, and ER Diagrams.</p>
                </div>
            </div>

            <!-- C# -->
            <div class="course-card">
                <div class="card-video">
                  <iframe width="560" height="315" src="https://www.youtube.com/embed/ZPxrO1F5JZg?si=QGAWGtxX9L5yy9wR" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Language</span>
                    <h3 class="course-title">C# Programming</h3>
                    <p class="course-desc">Deep dive into C# language features and .NET ecosystem.</p>
                </div>
            </div>

            <!-- Oracle -->
            <div class="course-card">
                <div class="card-video">
                 <iframe width="560" height="315" src="https://www.youtube.com/embed/yGU4YfSSjdM?si=oeWVJkif8MEktWTp" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Enterprise</span>
                    <h3 class="course-title">Oracle Database</h3>
                    <p class="course-desc">Oracle Cloud Infrastructure and Database management.</p>
                </div>
            </div>

            <!-- ASP.NET -->
            <div class="course-card">
                <div class="card-video">
                   <iframe width="560" height="315" src="https://www.youtube.com/embed/kdPtNMb8tPw?si=s5LuCOUj4IW8osqy" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Framework</span>
                    <h3 class="course-title">ASP.NET Core</h3>
                    <p class="course-desc">Build modern web apps using ASP.NET Core MVC.</p>
                </div>
            </div>

            <!-- VB.NET -->
            <div class="course-card">
                <div class="card-video">
                  <iframe width="560" height="315" src="https://www.youtube.com/embed/HFWQdGn5DaU?si=ta6G-RyKP4KN9l1L" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Legacy</span>
                    <h3 class="course-title">VB.NET Essentials</h3>
                    <p class="course-desc">Learn Visual Basic .NET for desktop applications.</p>
                </div>
            </div>

            <!-- Data Analytics -->
            <div class="course-card">
                <div class="card-video">
                  <iframe width="560" height="315" src="https://www.youtube.com/embed/VaSjiJMrq24?si=y05TY6rhKv4V65-y" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Analysis</span>
                    <h3 class="course-title">Data Analytics</h3>
                    <p class="course-desc">Analyze data using Python, Excel, and Power BI.</p>
                </div>
            </div>

            <!-- Basic Computer -->
            <div class="course-card">
                <div class="card-video">
                  <iframe width="560" height="315" src="https://www.youtube.com/embed/Vr7_oKFcEGM?si=38OW5keck8c24lzx" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Basics</span>
                    <h3 class="course-title">Computer Basics</h3>
                    <p class="course-desc">Essential computer skills: Hardware, Software, and Internet.</p>
                </div>
            </div>

            <!-- Artificial Intelligence -->
            <div class="course-card">
                <div class="card-video">
                    <iframe width="560" height="315" src="https://www.youtube.com/embed/vaLXPv0ewHU" title="AI Course" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>
                </div>
                <div class="card-body">
                    <span class="card-tag">Future Tech</span>
                    <h3 class="course-title">Artificial Intelligence</h3>
                    <p class="course-desc">Master AI fundamentals, Machine Learning, and Generative AI from scratch.</p>
                </div>
            </div>

        </div>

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
                            <li>info@learnflow.com</li>
                            <li>+1 (555) 123-4567</li>
                            <li>123 Education Lane, Tech City</li>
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
