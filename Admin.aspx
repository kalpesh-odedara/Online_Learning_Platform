 <%@ Page Language="C#" AutoEventWireup="true" CodeFile="Admin.aspx.cs" Inherits="Admin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <title>Admin Dashboard - LearnFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet" />
    <style>
        :root {
            --primary-color: #2563eb;
            --primary-dark: #1e40af;
            --text-dark: #111827;
            --text-light: #6b7280;
            --bg-light: #f3f4f6;
            --white: #ffffff;
            --shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', sans-serif; }
        body { background-color: var(--bg-light); color: var(--text-dark); display: flex; flex-direction: column; min-height: 100vh; }
        .container { max-width: 1280px; margin: 0 auto; padding: 0 24px; }

        header { background-color: var(--white); box-shadow: var(--shadow); position: sticky; top: 0; z-index: 50; }
        .navbar { display: flex; justify-content: space-between; align-items: center; height: 80px; }
        .logo { font-size: 1.75rem; font-weight: 800; color: var(--primary-color); text-decoration: none; }
        
        .dashboard-header { background: linear-gradient(135deg, #1e40af 0%, #3b82f6 100%); padding: 60px 0; color: white; text-align: center; }
        
        .admin-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 30px; padding: 40px 0; }
        .admin-card { background: var(--white); border-radius: 16px; padding: 40px 30px; text-align: center; box-shadow: var(--shadow); border: 1px solid #e5e7eb; display: flex; flex-direction: column; align-items: center; }
        
        .admin-card p { color: var(--text-light); margin-bottom: 25px; line-height: 1.5; }
        .admin-card h3 { margin-bottom: 15px; font-size: 1.4rem; color: #1f2937; }

        .card-icon { width: 70px; height: 70px; display: flex; align-items: center; justify-content: center; border-radius: 50%; margin: 0 auto 25px; font-size: 30px; }
        
        .card-service .card-icon { color: #10b981; background: #d1fae5; }
        .card-contact .card-icon { color: #f59e0b; background: #fef3c7; }
        .card-offer .card-icon { color: #ef4444; background: #fee2e2; }
        .card-login .card-icon { color: #6366f1; background: #e0e7ff; }

        .btn-action { background-color: var(--primary-color); color: white; padding: 12px 28px; border-radius: 8px; font-weight: 600; border: none; cursor: pointer; transition: 0.3s; margin-top: auto; width: 100%; }
        .btn-action:hover { background-color: var(--primary-dark); transform: translateY(-2px); }

        /* Offer Input Styling */
        .offer-input { width: 100%; padding: 12px; margin-bottom: 12px; border: 1px solid #d1d5db; border-radius: 8px; font-size: 0.9rem; background-color: #f9fafb; transition: 0.3s; }
        .offer-input:focus { outline: none; border-color: var(--primary-color); background-color: #fff; }

        .data-container { background: white; padding: 30px; border-radius: 12px; margin-top: 40px; margin-bottom: 60px; box-shadow: var(--shadow); border: 1px solid #e5e7eb; }
        .grid-style { width: 100%; border-collapse: collapse; margin-top: 15px; }
        .grid-style th { background: #f9fafb; padding: 12px; text-align: left; border-bottom: 2px solid #eee; color: var(--text-light); }
        .grid-style td { padding: 12px; border-bottom: 1px solid #eee; }

        footer { background-color: #111827; color: #d1d5db; padding: 20px 0; text-align: center; margin-top: auto; }

        .login-container { display: flex; justify-content: center; align-items: center; min-height: 60vh; width: 100%; background: linear-gradient(to bottom, #f3f4f6, #e5e7eb); padding: 20px; }
        .login-card { background: white; padding: 50px 40px; border-radius: 20px; box-shadow: var(--shadow); width: 100%; max-width: 420px; text-align: center; border: 1px solid white; }
        .form-group { text-align: left; margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; font-size: 0.9rem; color: #374151; }
        .form-control { width: 100%; padding: 12px 16px; border: 1px solid #d1d5db; border-radius: 8px; font-size: 1rem; background-color: #f9fafb; }
        .btn-login { width: 100%; padding: 14px; background: linear-gradient(135deg, #2563eb 0%, #1d4ed8 100%); color: white; border: none; border-radius: 8px; font-weight: 700; cursor: pointer; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <div class="container navbar">
                <a href="Home.aspx" class="logo">LearnFlow Admin</a>
                <asp:LinkButton ID="btnLogout" runat="server" OnClick="btnLogout_Click" style="font-weight:500; text-decoration:none;">Logout</asp:LinkButton>
            </div>
        </header>

        <div class="dashboard-header">
            <div class="container">
                <h1>Admin Panel</h1>
                <p>Manage Service, Contact and Offers</p>
            </div>
        </div>

        <asp:Panel ID="pnlLogin" runat="server" CssClass="login-container">
            <div class="login-card">
                <div class="login-header">
                    <h2>Admin Portal</h2>
                    <p>Please authenticate to continue</p>
                </div>
                <div class="form-group">
                    <label>Username</label>
                    <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" placeholder="Enter your ID"></asp:TextBox>
                </div>
                <div class="form-group">
                    <label>Password</label>
                    <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter your Password"></asp:TextBox>
                </div>
                <asp:Button ID="btnLogin" runat="server" Text="Secure Login" CssClass="btn-login" OnClick="btnLogin_Click" />
                <asp:Label ID="lblError" runat="server" ForeColor="#ef4444" style="display:block; margin-top:15px; font-size:0.9rem; font-weight:500;"></asp:Label>
            </div>
        </asp:Panel>

        <asp:Panel ID="pnlDashboard" runat="server" Visible="false">
            <section class="container">
                <div class="admin-grid">
                    <div class="admin-card card-service">
                        <div class="card-icon">⚙️</div>
                        <h3>SERVICE DATA</h3>
                        <p>View and manage instructor requests.</p>
                        <asp:Button ID="btnViewService" runat="server" Text="View Data" CssClass="btn-action" OnClick="btnViewService_Click" />
                    </div>

                    <div class="admin-card card-contact">
                        <div class="card-icon">📞</div>
                        <h3>CONTACT DATA</h3>
                        <p>Check user inquiries and feedback.</p>
                        <asp:Button ID="btnViewContact" runat="server" Text="View Data" CssClass="btn-action" OnClick="btnViewContact_Click" />
                    </div>

                    <div class="admin-card card-login">
                        <div class="card-icon">👤</div>
                        <h3>LOGIN DATA</h3>
                        <p>Manage registered user accounts.</p>
                        <asp:Button ID="btnViewLogin" runat="server" Text="View Data" CssClass="btn-action" OnClick="btnViewLogin_Click" />
                    </div>

                    <div class="admin-card card-offer">
                        <div class="card-icon">🎁</div>
                        <h3>UPLOAD OFFER</h3>
                        <asp:TextBox ID="txtOfferTitle" runat="server" CssClass="offer-input" placeholder="Offer Title"></asp:TextBox>
                        <asp:TextBox ID="txtOfferDetails" runat="server" CssClass="offer-input" placeholder="Offer Description" TextMode="MultiLine" Rows="2"></asp:TextBox>
                        <asp:TextBox ID="txtVideoLink" runat="server" CssClass="offer-input" placeholder="Video URL (YouTube Link)"></asp:TextBox>
                        <asp:Button ID="btnUploadOffer" runat="server" Text="Publish Offer" CssClass="btn-action" OnClick="btnUploadOffer_Click" />
                    </div>
                </div>

                <asp:Panel ID="pnlServiceData" runat="server" Visible="false" CssClass="data-container">
                    <h3 style="color:#10b981;">Service Table Records</h3>
                    <asp:GridView ID="gvService" runat="server" CssClass="grid-style" AutoGenerateColumns="true"></asp:GridView>
                </asp:Panel>

                <asp:Panel ID="pnlContactData" runat="server" Visible="false" CssClass="data-container">
                    <h3 style="color:#f59e0b;">Contact Table Records</h3>
                    <asp:GridView ID="gvContact" runat="server" CssClass="grid-style" AutoGenerateColumns="true"></asp:GridView>
                </asp:Panel>

                <asp:Panel ID="pnlLoginData" runat="server" Visible="false" CssClass="data-container">
                    <h3 style="color:#6366f1;">User Registration Records</h3>
                    <asp:GridView ID="gvLogin" runat="server" CssClass="grid-style" AutoGenerateColumns="true"></asp:GridView>
                </asp:Panel>
            </section>
        </asp:Panel>

        <footer>
            <p>&copy; 2026 LearnFlow Admin Panel</p>
        </footer>
    </form>
</body>
</html>