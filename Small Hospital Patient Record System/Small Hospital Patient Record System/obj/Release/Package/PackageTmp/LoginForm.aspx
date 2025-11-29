<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="LoginForm.aspx.cs" Inherits="Small_Hospital_Patient_Record_System.LoginForm" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Patient Record System — Login</title>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <script src="https://unpkg.com/feather-icons"></script>
    <style>
        :root {
            --bg1: #e0f2ff;
            --bg2: #f5fbff;
            --primary: #0ea5e9;
            --primary-600: #0284c7;
            --ring: rgba(14, 165, 233, .25);
            --card-bg: rgba(255, 255, 255, .8);
            --text: #0f172a;
            --muted: #64748b;
            --error: #e11d48;
            --border: rgba(2, 132, 199, .15);
        }
        html, body {
            height: 100%;
        }
        body {
            margin: 0;
            font-family: ui-sans-serif, -apple-system, Segoe UI, Roboto, Arial, "Noto Sans", "Helvetica Neue", sans-serif;
            background: linear-gradient(160deg, var(--bg1), var(--bg2));
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text);
            padding: 16px;
            box-sizing: border-box;
        }
        .bg-blur {
            position: fixed;
            inset: 0;
            pointer-events: none;
            z-index: 0;
        }
        .blob {
            position: absolute;
            filter: blur(60px);
            opacity: .45;
            border-radius: 50%;
            animation: float 12s ease-in-out infinite;
        }
        .blob.b1 { width: 420px; height: 420px; left: 18%; top: 22%; background: #7dd3fc; }
        .blob.b2 { width: 360px; height: 360px; left: 78%; top: 70%; background: #bae6fd; animation-delay: -3s; }
        @keyframes float {
            0%, 100% { transform: translate(-50%, -50%) scale(1); }
            50% { transform: translate(-50%, -52%) scale(1.02); }
        }
        .login-card {
            position: relative;
            z-index: 1;
            width: 100%;
            max-width: 480px; /* UPDATED: Increased width */
            background: var(--card-bg);
            backdrop-filter: saturate(130%) blur(6px);
            -webkit-backdrop-filter: saturate(130%) blur(6px);
            border: 1px solid var(--border);
            border-radius: 18px;
            box-shadow: 0 20px 40px rgba(2, 32, 71, .10), 0 4px 16px rgba(2, 32, 71, .06);
            padding: 32px; /* UPDATED: Increased padding */
            box-sizing: border-box;
        }
        .brand {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 24px; /* UPDATED: Increased margin */
        }
        .brand .icon {
            width: 36px;
            height: 36px;
            display: grid;
            place-items: center;
            border-radius: 12px;
            background: #e0f2fe;
            color: var(--primary);
            border: 1px solid var(--border);
            flex-shrink: 0;
        }
        .brand h1 {
            margin: 0;
            font-size: 20px;
            line-height: 1.2;
            font-weight: 800;
            color: var(--primary-600);
            letter-spacing: .2px;
        }
        label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: var(--muted);
            margin: 16px 0 6px;
        }
        .control {
            width: 100%;
            box-sizing: border-box;
            font-size: 15px;
            padding: 12px 12px;
            border: 1px solid #dbeafe;
            border-radius: 12px;
            background: #fff;
            transition: border-color .2s, box-shadow .2s;
        }
        .control:focus {
            outline: none;
            border-color: var(--primary);
            box-shadow: 0 0 0 4px var(--ring);
        }
        .pin-wrap {
            position: relative;
        }
        .pin-wrap .toggle {
            position: absolute;
            right: 10px;
            top: 50%;
            transform: translateY(-50%);
            border: none;
            background: transparent;
            cursor: pointer;
            padding: 6px;
            line-height: 0;
            color: var(--muted);
        }
        .btn {
            width: 100%;
            margin-top: 24px;
            background: var(--primary);
            color: #fff;
            border: none;
            padding: 12px 14px;
            font-size: 16px;
            font-weight: 700;
            border-radius: 12px;
            cursor: pointer;
            box-shadow: 0 10px 20px rgba(14, 165, 233, .25), 0 3px 8px rgba(14, 165, 233, .18);
            transition: transform .1s ease, box-shadow .2s ease, background .2s ease;
        }
        .btn:hover {
            background: var(--primary-600);
        }
        .btn:active {
            transform: translateY(1px);
        }
        .error-message {
            color: var(--error);
            margin-top: 12px;
            font-size: 14px;
            font-weight: 600;
            text-align: left;
            min-height: 1.2em;
        }
        @media (max-width: 480px) {
            .brand h1 {
                font-size: 18px;
            }
            .login-card {
                padding: 24px;
            }
        }
    </style>
</head>

<body>
    <div class="bg-blur">
        <div class="blob b1"></div>
        <div class="blob b2"></div>
    </div>

    <form id="form1" runat="server">
        <div class="login-card">
            <div class="brand">
                <div class="icon"><i data-feather="activity" aria-hidden="true"></i></div>
                <h1>Small Hospital PRS</h1>
            </div>

            <div>
                <label for="<%= txtHospitalCode.ClientID %>">Hospital Code</label>
                <asp:TextBox ID="txtHospitalCode" runat="server" CssClass="control" placeholder="e.g. SHP001" />
            </div>

            <div>
                <label for="<%= txtUserCode.ClientID %>">User Code</label>
                <asp:TextBox ID="txtUserCode" runat="server" CssClass="control" placeholder="e.g. DR007" />
            </div>

            <div>
                <label for="<%= txtPin.ClientID %>">PIN</label>
                <div class="pin-wrap">
                    <asp:TextBox ID="txtPin" runat="server" TextMode="Password" CssClass="control" placeholder="Enter PIN" />
                    <button type="button" class="toggle" id="togglePin" aria-label="Show PIN">
                        <i data-feather="eye"></i>
                    </button>
                </div>
            </div>

            <asp:Button ID="btnLogin" runat="server" Text="Sign in" CssClass="btn" OnClick="btnLogin_Click" />

            <asp:Label ID="lblMessage" runat="server" CssClass="error-message"></asp:Label>

        </div>
    </form>

    <script>
        if (window.feather) {
            feather.replace();
        }
        (function () {
            var pinInput = document.getElementById('<%= txtPin.ClientID %>');
            var toggleBtn = document.getElementById('togglePin');
            if (!pinInput || !toggleBtn) return;

            var isVisible = false;
            toggleBtn.addEventListener('click', function () {
                isVisible = !isVisible;
                pinInput.setAttribute('type', isVisible ? 'text' : 'password');
                toggleBtn.setAttribute('aria-label', isVisible ? 'Hide PIN' : 'Show PIN');
                toggleBtn.innerHTML = isVisible ? '<i data-feather="eye-off"></i>' : '<i data-feather="eye"></i>';
                if (window.feather) {
                    feather.replace();
                }
            });
        })();
    </script>
</body>
</html>