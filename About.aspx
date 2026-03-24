<%@ Page Language="C#" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="About" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>About Us - LearnFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        /* Based on Home.aspx variable set for consistency */
        :root {
            --primary-color: #2563eb; 
            --secondary-color: #1e40af;
            --accent-color: #f59e0b;
            --text-dark: #1f2937;
            --text-light: #6b7280;
            --bg-light: #f9fafb;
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
            line-height: 1.8; /* Slightly increased for readability of large text */
        }

        a { text-decoration: none; color: inherit; }
        ul { list-style: none; }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Header / Navbar (Same as Home.aspx) */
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

        .nav-links { display: flex; gap: 30px; }
        .nav-links a { font-weight: 500; color: var(--text-dark); transition: color 0.3s; }
        .nav-links a:hover { color: var(--primary-color); }

        /* Page Hero */
        .page-hero {
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('images/about_bg.png');
            background-size: cover;
            background-position: center;
            height: 400px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: var(--white);
            text-align: center;
        }

        .page-hero h1 { font-size: 3.5rem; font-weight: 700; margin-bottom: 20px; }
        .breadcrumb { font-size: 1.1rem; opacity: 0.9; }
        .breadcrumb a { color: #dbeafe; font-weight: 600; }

        /* Our Story */
        .story-section { padding: 80px 0; }
        .story-content { max-width: 800px; margin: 0 auto; text-align: center; }
        .section-title { font-size: 2.5rem; margin-bottom: 2rem; color: var(--text-dark); }
        .story-text { font-size: 1.1rem; color: var(--text-light); margin-bottom: 20px; text-align: left; }
        
        /* Mission & Vision */
        .mission-vision { padding: 80px 0; background-color: var(--bg-light); }
        .mv-grid {
            display: flex;
            align-items: center;
            gap: 60px;
        }
        .mv-image img { width: 100%; border-radius: 12px; box-shadow: 0 20px 40px rgba(0,0,0,0.1); }
        .mv-text h3 { font-size: 2rem; color: var(--primary-color); margin-bottom: 15px; margin-top: 20px; }
        .mv-text p { font-size: 1rem; color: var(--text-light); margin-bottom: 10px; }

        /* Core Values */
        .values-section { padding: 80px 0; }
        .values-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 30px; margin-top: 40px; }
        .value-card {
            padding: 40px;
            background: var(--white);
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            text-align: center;
            transition: transform 0.3s;
        }
        .value-card:hover { transform: translateY(-5px); border-color: var(--primary-color); shadow: 0 10px 20px rgba(0,0,0,0.05); }
        .value-icon { font-size: 2.5rem; margin-bottom: 20px; display: block; }
        .value-card h4 { font-size: 1.3rem; margin-bottom: 15px; }

        /* Team Section */
        .team-section { padding: 80px 0; background-color: #f8fafc; }
        .team-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 40px; margin-top: 50px; }
        .team-card {
            background: var(--white);
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            text-align: center;
            padding-bottom: 30px;
        }
        .team-card img { width: 100%; height: 350px; object-fit: cover; }
        .team-info { padding: 20px; }
        .team-name { font-size: 1.5rem; font-weight: 700; margin-bottom: 5px; }
        .team-role { color: var(--primary-color); font-weight: 600; margin-bottom: 15px; }
        .team-bio { font-size: 0.9rem; color: var(--text-light); }

        /* Culture */
        .culture-section { padding: 80px 0; }
        .culture-wrapper { display: flex; align-items: center; gap: 60px; }
        .culture-text { flex: 1; }
        .culture-image { flex: 1; }
        .culture-image img { width: 100%; border-radius: 12px; box-shadow: 0 10px 30px rgba(0,0,0,0.1); }
        .perk-list { margin-top: 20px; display: grid; grid-template-columns: 1fr 1fr; gap: 15px; }
        .perk-item { display: flex; align-items: center; gap: 10px; font-weight: 600; color: var(--text-dark); }
        .perk-item span { color: var(--primary-color); }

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

        .footer-col h4 { font-size: 1.3rem; margin-bottom: 25px; color: var(--white); font-weight: 700; }
        .footer-col ul li { margin-bottom: 12px; }
        .footer-col ul li a { color: #9ca3af; transition: color 0.3s; }
        .footer-col ul li a:hover { color: var(--white); padding-left: 5px; }
        .copyright { text-align: center; padding-top: 30px; border-top: 1px solid #374151; color: #9ca3af; font-size: 0.9rem; }

        @media (max-width: 900px) {
            .navbar { flex-direction: column; height: auto; padding: 20px 0; }
            .nav-links { flex-wrap: wrap; justify-content: center; margin-top: 20px; }
            .mv-grid, .culture-wrapper { flex-direction: column; }
            .page-hero h1 { font-size: 2.5rem; }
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

        <!-- Page Hero -->
        <div class="page-hero">
            <h1>About Us</h1>
            <div class="breadcrumb">
                <a href="Home.aspx">Home</a> / About Us
            </div>
        </div>

        <!-- Our Story -->
        <section class="story-section">
            <div class="container story-content">
                <h2 class="section-title">Who We Are</h2>
                <div class="story-text">
                    <p>Founded in 2015, LearnFlow began as a small collaborative project between three university friends who shared a common frustration: quality education was either inaccessible, expensive, or outdated. We believed that knowledge should be a universal right, not a privilege.</p>
                    <br />
                    <p>What started in a small garage has now grown into a global community of over 15,000 learners and 500+ expert instructors. We've dedicated ourselves to bridging the gap between traditional education and the rapidly evolving demands of the modern workforce.</p>
                    <br />
                    <p>Our platform isn't just about watching videos; it's about building careers, fostering creativity, and connecting people. Whether you're a student looking to break into tech, a professional aiming for a promotion, or a lifelong learner pursuing a passion, LearnFlow is here to support your journey every step of the way.</p>
                </div>
            </div>
        </section>

        <!-- Mission & Vision -->
        <section class="mission-vision">
            <div class="container mv-grid">
                <div class="mv-image">
                    <img src="images/story_final.png" alt="Learning Environment" />
                </div>
                <div class="mv-text">
                    <h3>Our Mission</h3>
                    <p>To democratize education by providing high-quality, affordable, and accessible learning resources to anyone, anywhere in the world. We strive to empower individuals to unlock their full potential and shape their own futures.</p>
                    
                    <h3>Our Vision</h3>
                    <p>We envision a world where the barriers to education are removed, where skills are the new currency, and where continuous learning is a lifestyle. We aim to be the world's leading destination for online professional development.</p>
                </div>
            </div>
        </section>

        <!-- Core Values -->
        <section class="values-section">
            <div class="container">
                <h2 class="section-title" style="text-align:center;">Our Core Values</h2>
                <div class="values-grid">
                    <div class="value-card">
                        <span class="value-icon">🚀</span>
                        <h4>Innovation</h4>
                        <p>We constantly push the boundaries of educational technology to create better learning experiences.</p>
                    </div>
                    <div class="value-card">
                        <span class="value-icon">🤝</span>
                        <h4>Community</h4>
                        <p>We believe in the power of connection. Learning is better when we do it together.</p>
                    </div>
                    <div class="value-card">
                        <span class="value-icon">⭐</span>
                        <h4>Excellence</h4>
                        <p>We are committed to the highest quality in everything we do, from content to support.</p>
                    </div>
                    <div class="value-card">
                        <span class="value-icon">💡</span>
                        <h4>Accessibility</h4>
                        <p>We work tirelessly to ensure our platform is inclusive and accessible to everyone.</p>
                    </div>
                </div>
            </div>
        </section>

        <!-- The Team -->
        <section class="team-section">
            <div class="container">
                <h2 class="section-title" style="text-align:center;">Meet the Minds</h2>
                <p style="text-align:center; color:var(--text-light); max-width:600px; margin:0 auto;">The passionate individuals driving our mission forward.</p>
                <div class="team-grid">
                    <div class="team-card">
                        <img src="images/ceo_final.png" alt="CEO" />
                        <div class="team-info">
                            <h3 class="team-name">Ramesh Kumar</h3>
                            <p class="team-role">CEO & Co-Founder</p>
                            <p class="team-bio">Former tech consultant with a passion for education reform. Ramesh leads the strategic vision of LearnFlow.</p>
                        </div>
                    </div>
                    <div class="team-card">
                        <img src="images/cto_final.png" alt="CTO" />
                        <div class="team-info">
                            <h3 class="team-name">Anjali Sharma</h3>
                            <p class="team-role">Chief Technology Officer</p>
                            <p class="team-bio">Full-stack wizard and AI enthusiast ensuring our platform stays at the cutting edge of technology.</p>
                        </div>
                    </div>
                    <div class="team-card">
                        <img src="images/education_head_final.png" alt="Head of Education" />
                        <div class="team-info">
                            <h3 class="team-name">Dr. Shreedevi Mehta</h3>
                            <p class="team-role">Head of Education</p>
                            <p class="team-bio">Previously a Dean at a top university, Jully ensures all our curriculum meets rigorous academic standards.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Culture -->
        <section class="culture-section">
            <div class="container culture-wrapper">
                <div class="culture-text">
                    <p class="section-subtitle" style="color:var(--primary-color); font-weight:600; text-transform:uppercase;">Life at LearnFlow</p>
                    <h2 class="section-title" style="margin-bottom:1rem; text-align:left;">More Than Just a Workplace</h2>
                    <p style="color:var(--text-light); margin-bottom:20px;">We are a diverse team of dreamers, doers, and lifelong learners. Our culture is built on trust, autonomy, and a shared passion for making a difference. We work hard, celebrate our wins, and support each other's growth.</p>
                    <div class="perk-list">
                        <div class="perk-item"><span>✓</span> Remote First Culture</div>
                        <div class="perk-item"><span>✓</span> Hackathons</div>
                        <div class="perk-item"><span>✓</span> Learning Stipend</div>
                        <div class="perk-item"><span>✓</span> Health & Wellness</div>
                    </div>
                </div>
                <div class="culture-image">
                    <img src="images/culture_final.png" alt="Indian Office Culture" />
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
