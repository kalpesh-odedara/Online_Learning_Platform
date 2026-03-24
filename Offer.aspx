<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Offer.aspx.cs" Inherits="Offer" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Special Offers - LearnFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-dark: #1e40af;
            --text-dark: #111827;
            --text-light: #6b7280;
            --bg-light: #f9fafb;
            --white: #ffffff;
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', sans-serif; }
        body { background-color: var(--bg-light); color: var(--text-dark); line-height: 1.6; }
        a { text-decoration: none; }
        .container { max-width: 1280px; margin: 0 auto; padding: 0 24px; }

        header { background-color: var(--white); box-shadow: var(--shadow); position: sticky; top: 0; z-index: 50; }
        .navbar { display: flex; justify-content: space-between; align-items: center; height: 80px; }
        .logo { font-size: 1.75rem; font-weight: 800; color: var(--primary-color); }
        .nav-links { display: flex; list-style: none; gap: 32px; }
        .nav-links a { font-weight: 500; color: var(--text-dark); transition: 0.3s; }
        .nav-links a.active { color: var(--primary-color); }

        .page-header { background: linear-gradient(135deg, #7c3aed 0%, #d946ef 100%); padding: 80px 0; text-align: center; color: white; }
        .page-header h1 { font-size: 3rem; margin-bottom: 15px; }

        .offers-section { padding: 60px 0; }
        .offers-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(320px, 1fr)); gap: 30px; }
        .offer-card { background: white; border-radius: 15px; overflow: hidden; box-shadow: var(--shadow); border: 1px solid #e5e7eb; display: flex; flex-direction: column; transition: 0.3s; }
        .offer-card:hover { transform: translateY(-5px); }
        .offer-image { height: 150px; background: #f3f4f6; display: flex; align-items: center; justify-content: center; font-size: 3rem; }
        .offer-body { padding: 25px; flex-grow: 1; text-align: center; }
        .offer-title { font-size: 1.4rem; margin-bottom: 10px; color: #1f2937; }
        .offer-desc { color: var(--text-light); margin-bottom: 20px; font-size: 0.95rem; }

        .btn-claim { display: block; width: 100%; padding: 12px; background: #111827; color: white; border-radius: 8px; font-weight: 600; margin-top: 10px; border: none; cursor: pointer; text-align: center; }
        .btn-video { background: #ef4444; margin-bottom: 8px; }

        .countdown-banner { background: #fffbeb; border: 1px solid #fcd34d; padding: 15px; border-radius: 10px; text-align: center; margin-bottom: 40px; }
        
        footer { background: #111827; color: #9ca3af; padding: 40px 0; text-align: center; margin-top: 40px; }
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
                    <li><a href="Offer.aspx" class="active">Offer</a></li>
                    <li><a href="Service.aspx">Service</a></li>
                    <li><a href="About.aspx">About</a></li>
                    <li><a href="Contact.aspx">Contact</a></li>
                </ul>
            </div>
        </header>

        <div class="page-header">
            <div class="container">
                <h1>Special Offers</h1>
                <p>Exclusive deals and resources just for you.</p>
            </div>
        </div>

        <div class="container offers-section">
            <div class="countdown-banner">
                <p style="color: #b45309; font-weight: 600;">🔥 Limited Time Offer Ends In: <span id="timer">23:59:59</span></p>
            </div>

            <div class="offers-grid">
                <asp:Repeater ID="rptOffers" runat="server">
                    <ItemTemplate>
                        <div class="offer-card">
                            <div class="offer-image">🎁</div>
                            <div class="offer-body">
                                <h3 class="offer-title"><%# Eval("Title") %></h3>
                                <p class="offer-desc"><%# Eval("Description") %></p>
                                
                                <%# !string.IsNullOrEmpty(Eval("VideoLink").ToString()) ? 
                                    "<a href='" + Eval("VideoLink") + "' target='_blank' class='btn-claim btn-video'>Watch Video</a>" : "" %>
                                
                                <a href="Contact.aspx" class="btn-claim">Claim Offer</a>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <footer>
            <div class="container">
                <div class="footer-grid" style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 40px; margin-bottom: 40px; text-align: left;">
                    <div class="footer-col">
                        <h4 style="margin-bottom: 20px; color: white;">LearnFlow.</h4>
                        <p>Empowering learners worldwide to achieve their dreams through quality online education.</p>
                    </div>
                    <div class="footer-col">
                        <h4 style="margin-bottom: 20px; color: white;">Quick Links</h4>
                        <ul style="list-style: none;">
                            <li><a href="Home.aspx" style="color: #9ca3af;">Home</a></li>
                            <li><a href="Courses.aspx" style="color: #9ca3af;">Courses</a></li>
                            <li><a href="Contact.aspx" style="color: #9ca3af;">Contact</a></li>
                        </ul>
                    </div>
                    <div class="footer-col">
                        <h4 style="margin-bottom: 20px; color: white;">Contact</h4>
                        <ul style="list-style: none;">
                            <li>sujen12learnflow@gmail.com</li>
                            <li>93285 92154</li>
                            <li>Junagadh City</li>
                        </ul>
                    </div>
                </div>
                <p style="border-top: 1px solid #374151; padding-top: 20px;">&copy; 2026 LearnFlow. All rights reserved.</p>
            </div>
        </footer>

        <script type="text/javascript">
            function startTimer(duration, display) {
                var timer = duration, hours, minutes, seconds;
                setInterval(function () {
                    hours = parseInt(timer / 3600, 10);
                    minutes = parseInt((timer % 3600) / 60, 10);
                    seconds = parseInt(timer % 60, 10);
                    hours = hours < 10 ? "0" + hours : hours;
                    minutes = minutes < 10 ? "0" + minutes : minutes;
                    seconds = seconds < 10 ? "0" + seconds : seconds;
                    display.textContent = hours + ":" + minutes + ":" + seconds;
                    if (--timer < 0) { timer = duration; }
                }, 1000);
            }

            window.onload = function () {
                var display = document.querySelector('#timer');
                startTimer(60 * 60 * 24, display);
            };
        </script>
    </form>
</body>
</html>