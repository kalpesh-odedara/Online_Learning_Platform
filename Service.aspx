<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Service.aspx.cs" Inherits="Service" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Become an Instructor - LearnFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        /* Design System */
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

        a { text-decoration: none; color: inherit; }
        ul { list-style: none; }

        .container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* Header */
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

        /* Hero */
        .page-header {
            background: linear-gradient(135deg, #059669 0%, #10b981 100%);
            padding: 100px 0;
            text-align: center;
            color: white;
        }

        .page-header h1 {
            font-size: 3rem;
            font-weight: 800;
            margin-bottom: 20px;
        }

        /* Content Grid */
        .content-section {
            padding: 80px 0;
        }

        .layout-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: start;
        }

        /* Benefits Benefits */
        .benefits-card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: var(--shadow);
        }

        .benefits-card h2 {
            font-size: 2rem;
            margin-bottom: 30px;
            color: var(--text-dark);
        }

        .benefit-item {
            display: flex;
            gap: 20px;
            margin-bottom: 30px;
        }

        .benefit-icon {
            width: 50px;
            height: 50px;
            background: #d1fae5;
            color: #059669;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            flex-shrink: 0;
        }

        .benefit-text h3 {
            font-size: 1.25rem;
            margin-bottom: 5px;
        }

        .benefit-text p {
            color: var(--text-light);
            font-size: 0.95rem;
        }

        /* Form */
        .form-card {
            background: white;
            padding: 40px;
            border-radius: 20px;
            box-shadow: var(--shadow);
            border: 1px solid #e5e7eb;
        }

        .form-card h2 {
            font-size: 1.8rem;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #374151;
            font-size: 0.9rem;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            border: 1px solid #d1d5db;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
        }

        .btn-submit {
            width: 100%;
            padding: 16px;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: 8px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: background 0.3s;
            margin-top: 10px;
        }

        .btn-submit:hover {
            background-color: var(--primary-dark);
        }

        /* Footer */
        footer {
            background-color: #111827;
            color: #d1d5db;
            padding: 80px 0 30px;
            margin-top: auto;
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

        @media (max-width: 900px) {
            .layout-grid {
                grid-template-columns: 1fr;
            }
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
    <script type="text/javascript">
        function showSuccessAlert() {
            // Validate required fields roughly (optional but good UI)
            var name = document.getElementById('<%= txtName.ClientID %>').value;
            var email = document.getElementById('<%= txtEmail.ClientID %>').value;
            
            if(name != "" && email != "") {
                alert("Your Message will sucessfully! , we will upload your video as soon possible if it is correct and right's data");
                return true; // Proceed with postback if needed, or false to stop
            }
            return true;
        }
    </script>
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
                    <li><a href="Service.aspx" class="active">Service</a></li>
                    <li><a href="About.aspx">About</a></li>
                    <li><a href="Contact.aspx">Contact</a></li>
                </ul>
            </div>
        </header>

        <!-- Hero -->
        <div class="page-header">
            <div class="container">
                <h1>Share Your Knowledge</h1>
                <p>Join our team of expert instructors and impact millions of students worldwide.</p>
            </div>
        </div>

        <div class="container content-section">
            <div class="layout-grid">
                
                <!-- Benefits Section -->
                <div class="benefits-card">
                    <h2>Why Teach with Us?</h2>
                    
                    <div class="benefit-item">
                        <div class="benefit-icon"><i class="fas fa-globe"></i></div>
                        <div class="benefit-text">
                            <h3>Global Impact</h3>
                            <p>Reach students from over 180 countries and help them change their lives through learning.</p>
                        </div>
                    </div>

                    <div class="benefit-item">
                        <div class="benefit-icon"><i class="fas fa-hand-holding-usd"></i></div>
                        <div class="benefit-text">
                            <h3>Earn Income</h3>
                            <p>Get paid for every student who enrolls in your course. Top instructors earn over $100k/year.</p>
                        </div>
                    </div>

                    <div class="benefit-item">
                        <div class="benefit-icon"><i class="fas fa-graduation-cap"></i></div>
                        <div class="benefit-text">
                            <h3>Inspire Students</h3>
                            <p>Share your passion and expertise to help others start careers in tech and business.</p>
                        </div>
                    </div>

                    <div class="benefit-item">
                        <div class="benefit-icon"><i class="fas fa-rocket"></i></div>
                        <div class="benefit-text">
                            <h3>We Market For You</h3>
                            <p>Focus on teaching. We handle the marketing, sales, and platform infrastructure.</p>
                        </div>
                    </div>

                </div>

                <!-- Registration Form -->
                <div class="form-card">
                    <h2>Instructor Registration</h2>
                    
                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="john@example.com"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Qualification</label>
                        <asp:TextBox ID="txtQualification" runat="server" CssClass="form-control" placeholder="e.g. MSc Computer Science"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Current Address</label>
                        <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="City, Country"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Past Experience</label>
                        <asp:TextBox ID="txtExperience" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Describe your teaching or industry experience"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Demo Video Link (Drive/YouTube)</label>
                        <asp:TextBox ID="txtVideoLink" runat="server" CssClass="form-control" placeholder="https://..."></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Message on Video</label>
                        <asp:TextBox ID="txtMessage" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="What will students learn from your video?"></asp:TextBox>
                    </div>

                    <asp:Button ID="btnSubmit" runat="server" Text="Submit Application" CssClass="btn-submit" OnClientClick="return showSuccessAlert();" OnClick="btnSubmit_Click" />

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
