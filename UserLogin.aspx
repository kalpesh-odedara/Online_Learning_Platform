<%@ Page Language="C#" AutoEventWireup="true" CodeFile="UserLogin.aspx.cs" Inherits="UserLogin" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login & Sign Up - LearnFlow</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <style>
        :root {
            --primary-color: #2563eb; 
            --secondary-color: #1e40af;
            --accent-color: #f59e0b;
            --text-dark: #1f2937;
            --text-light: #6b7280;
            --bg-light: #f3f4f6;
            --white: #ffffff;
            --shadow: 0 10px 25px rgba(0,0,0,0.1);
        }

        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; }

        body {
            background: linear-gradient(135deg, #f3f4f6 0%, #e5e7eb 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .login-container {
            background: var(--white);
            width: 100%;
            max-width: 450px;
            padding: 40px;
            border-radius: 16px;
            box-shadow: var(--shadow);
        }

        .login-header { text-align: center; margin-bottom: 30px; }
        .login-header h1 { color: var(--primary-color); font-size: 2rem; font-weight: 800; margin-bottom: 8px; }
        .login-header p { color: var(--text-light); font-size: 0.95rem; }

        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: 600; color: var(--text-dark); font-size: 0.9rem; }
        .form-control { width: 100%; padding: 12px 16px; border: 2px solid #e5e7eb; border-radius: 8px; font-size: 1rem; outline: none; transition: 0.3s; }
        .form-control:focus { border-color: var(--primary-color); background-color: #f8faff; }

        .btn-login { width: 100%; padding: 14px; background-color: var(--primary-color); color: var(--white); border: none; border-radius: 8px; font-size: 1rem; font-weight: 700; cursor: pointer; transition: 0.3s; margin-top: 10px; }
        .btn-login:hover { background-color: var(--secondary-color); transform: translateY(-2px); }

        .login-footer { margin-top: 25px; text-align: center; font-size: 0.9rem; color: var(--text-light); }
        .login-footer a { color: var(--primary-color); font-weight: 600; text-decoration: none; cursor: pointer; }

        .alert-error { background-color: #fee2e2; color: #b91c1c; padding: 12px; border-radius: 8px; margin-bottom: 20px; font-size: 0.9rem; display: none; }
        .signup-toggle { cursor: pointer; color: var(--primary-color); font-weight: 600; }
    </style>
    <script>
        function toggleMode(isSignUp) {
            document.getElementById('nameGroup').style.display = isSignUp ? 'block' : 'none';
            document.getElementById('btnSubmit').value = isSignUp ? 'Create Account' : 'Sign In';
            document.getElementById('headerText').innerText = isSignUp ? 'Join LearnFlow.' : 'Welcome back!';
            document.getElementById('footerText').innerHTML = isSignUp ? 
                'Already have an account? <a onclick="toggleMode(false)">Sign In</a>' : 
                'Don\'t have an account? <a onclick="toggleMode(true)">Create Account</a>';
            document.getElementById('hidMode').value = isSignUp ? 'signup' : 'login';
        }
    </script>
</head>
<body>
    <div class="login-container">
        <div class="login-header">
            <h1>LearnFlow.</h1>
            <p id="headerText">Welcome back!</p>
        </div>
        
        <form id="form1" runat="server">
            <asp:HiddenField ID="hidMode" runat="server" Value="login" />
            
            <div id="alertBox" runat="server" class="alert-error" visible="false">
                <asp:Label ID="lblError" runat="server"></asp:Label>
            </div>

            <div class="form-group" id="nameGroup" style="display: none;">
                <label>Full Name</label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label>Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="example@email.com" TextMode="Email"></asp:TextBox>
            </div>
            
            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" placeholder="••••••••" TextMode="Password"></asp:TextBox>
            </div>
            
            <asp:Button ID="btnSubmit" runat="server" Text="Sign In" CssClass="btn-login" OnClick="btnSubmit_Click" />
            
            <div class="login-footer" id="footerText">
                Don't have an account? <a onclick="toggleMode(true)">Create Account</a>
            </div>
        </form>
    </div>
</body>
</html>
