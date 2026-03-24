<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="Contact" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Contact Us - LearnFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
         /* Reusing core styles */
        :root {
            --primary-color: #2563eb; 
            --secondary-color: #1e40af;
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
            line-height: 1.6;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        a { text-decoration: none; color: inherit; }
        ul { list-style: none; }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        /* Navbar */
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
            background: linear-gradient(rgba(0,0,0,0.6), rgba(0,0,0,0.6)), url('images/contact_bg.png');
            background-size: cover;
            background-position: center;
            height: 300px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: var(--white);
        }

        .page-hero h1 { font-size: 3rem; font-weight: 700; }

        /* Contact Section */
        .contact-section { padding: 80px 0; flex-grow: 1; }
        .contact-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
        }

        /* Form */
        .contact-form {
            background: var(--bg-light);
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.05);
        }

        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: var(--text-dark); }
        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #d1d5db;
            border-radius: 6px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }
        .form-control:focus { outline: none; border-color: var(--primary-color); }

        .btn-submit {
            background-color: var(--primary-color);
            color: var(--white);
            border: none;
            padding: 14px 28px;
            font-size: 1rem;
            font-weight: 600;
            border-radius: 6px;
            cursor: pointer;
            width: 100%;
            transition: background 0.3s;
        }
        .btn-submit:hover { background-color: var(--secondary-color); }

        /* Map & Info */
        .contact-info { display: flex; flex-direction: column; gap: 30px; }
        .info-card {
            background: var(--white);
            border: 1px solid #e5e7eb;
            padding: 20px;
            border-radius: 8px;
        }
        .info-card h4 { color: var(--primary-color); margin-bottom: 10px; font-size: 1.2rem; }
        .map-container {
            width: 100%;
            height: 300px;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }
        iframe { width: 100%; height: 100%; border: 0; }

        /* Footer */
        footer {
            background-color: #111827;
            color: #d1d5db;
            padding: 50px 0 30px;
            margin-top: auto;
        }
        .copyright { text-align: center; border-top: 1px solid #374151; padding-top: 20px; }

        @media (max-width: 900px) {
            .navbar { flex-direction: column; height: auto; padding: 20px 0; }
            .nav-links { margin-top: 20px; flex-wrap: wrap; justify-content: center; }
            .contact-grid { grid-template-columns: 1fr; gap: 40px; }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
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

        <div class="page-hero">
            <h1>Get In Touch</h1>
        </div>

        <section class="contact-section">
            <div class="container contact-grid">
                
                <!-- Contact Form -->
                <div class="contact-form">
                    <h2 style="margin-bottom:20px; color:var(--text-dark);">Send us a Message</h2>
                    
                    <div class="form-group">
                        <label>Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="John Doe"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group">
                        <label>Job Title</label>
                        <asp:TextBox ID="txtTitle" runat="server" CssClass="form-control" placeholder="Software Engineer"></asp:TextBox>
                    </div>

                    <div class="form-group">
                        <label>Message</label>
                        <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-control" placeholder="How can we help you?"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="rfvMessage" runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required" ForeColor="Red" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn-submit" OnClick="btnSubmit_Click" />
                </div>

                <!-- Info & Map -->
                <div class="contact-info">
                    <div class="info-card">
                        <h4>📍 Visit Us</h4>
                        <p>Junagadh City</p>
                    </div>
                    <div class="info-card">
                        <h4>📧 Email Us</h4>
                        <p>sujen12learnflow@gmail.com</p>
                    </div>
                    <div class="info-card">
                        <h4>📞 Call Us</h4>
                        <p>93285 92154</p>
                    </div>
                    
                    <div class="map-container">
                        <!-- Google Map Embed -->
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3168.628236556408!2d-122.08625158469233!3d37.42206557982567!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x808fba02425dad8f%3A0x6c296c66619367!2sGoogleplex!5e0!3m2!1sen!2sus!4v1614728736465!5m2!1sen!2sus" allowfullscreen="" loading="lazy"></iframe>
                    </div>
                </div>
            </div>
        </section>

        <footer>
            <div class="container">
                <p class="copyright">&copy; 2026 LearnFlow. All rights reserved.</p>
            </div>
        </footer>
    </form>
</body>
</html>
