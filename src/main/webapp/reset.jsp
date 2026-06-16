<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reset Password - EHMS</title>
<style>
  *{margin:0;padding:0;box-sizing:border-box;}
  body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,var(--g1,#f59e0b) 0%,var(--g2,#d97706) 50%,var(--g3,#b45309) 100%);min-height:100vh;display:flex;flex-direction:column;transition:all 0.3s;}
  body.theme-purple{--g1:#4c1d95;--g2:#6d28d9;--g3:#7c3aed;}
  body.theme-blue{--g1:#1e3a8a;--g2:#2563eb;--g3:#0ea5e9;}
  body.theme-green{--g1:#14532d;--g2:#15803d;--g3:#059669;}
  body.theme-rose{--g1:#9f1239;--g2:#be123c;--g3:#e11d48;}
  body.theme-dark{--g1:#0f172a;--g2:#1e293b;--g3:#334155;}
  body.theme-amber{--g1:#f59e0b;--g2:#d97706;--g3:#b45309;}
  .theme-float{position:fixed;top:10px;right:16px;background:rgba(255,255,255,0.15);backdrop-filter:blur(8px);border:1px solid rgba(255,255,255,0.25);border-radius:30px;padding:6px 14px;display:flex;align-items:center;gap:8px;z-index:100;}
  .theme-float span{font-size:11px;font-weight:700;color:#fff;}
  .theme-dot{width:18px;height:18px;border-radius:50%;cursor:pointer;border:2px solid transparent;transition:transform 0.2s,border-color 0.2s;}
  .theme-dot:hover{transform:scale(1.2);}
  .theme-dot.active{border-color:#fff;}
  .dot-purple{background:linear-gradient(135deg,#4c1d95,#7c3aed);}
  .dot-blue{background:linear-gradient(135deg,#1e3a8a,#3b82f6);}
  .dot-green{background:linear-gradient(135deg,#14532d,#16a34a);}
  .dot-rose{background:linear-gradient(135deg,#9f1239,#e11d48);}
  .dot-dark{background:linear-gradient(135deg,#0f172a,#6366f1);}
  nav{background:rgba(0,0,0,0.2);padding:14px 40px;display:flex;justify-content:space-between;align-items:center;}
  .nav-brand{color:#fff;font-size:22px;font-weight:800;text-decoration:none;}
  .nav-brand span{color:rgba(255,255,255,0.6);}
  .nav-links a{color:rgba(255,255,255,0.8);text-decoration:none;margin-left:20px;font-size:14px;font-weight:500;padding:6px 14px;border-radius:6px;transition:background 0.2s;}
  .nav-links a:hover{background:rgba(255,255,255,0.15);color:#fff;}
  .main{flex:1;display:flex;align-items:center;justify-content:center;padding:50px 20px;}
  .reset-card{background:#fff;border-radius:18px;width:100%;max-width:460px;padding:50px 44px;box-shadow:0 24px 60px rgba(0,0,0,0.25);}
  .card-header{text-align:center;margin-bottom:28px;}
  .card-icon{width:70px;height:70px;background:linear-gradient(135deg,#f59e0b,#d97706);border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 16px;color:#fff;font-size:26px;font-weight:900;}
  .card-header h1{font-size:26px;font-weight:800;color:#1e293b;}
  .card-header p{color:#64748b;font-size:14px;margin-top:6px;line-height:1.5;}
  .info-box{background:#fffbeb;border:1px solid #fde68a;border-left:4px solid #f59e0b;border-radius:8px;padding:12px 16px;font-size:13px;color:#78350f;margin-bottom:26px;line-height:1.5;}
  .form-group{margin-bottom:22px;}
  .form-group label{display:block;font-size:12px;font-weight:600;color:#374151;margin-bottom:7px;text-transform:uppercase;letter-spacing:0.5px;}
  .input-wrap{position:relative;}
  .input-wrap .icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:#9ca3af;font-size:15px;font-weight:700;}
  .input-wrap input{width:100%;padding:13px 14px 13px 42px;border:2px solid #e5e7eb;border-radius:9px;font-size:15px;color:#1e293b;outline:none;transition:border-color 0.2s;background:#f9fafb;}
  .input-wrap input:focus{border-color:#f59e0b;background:#fff;}
  .btn-submit{width:100%;padding:15px;background:linear-gradient(135deg,#f59e0b,#d97706);color:#fff;border:none;border-radius:9px;font-size:16px;font-weight:700;cursor:pointer;transition:opacity 0.2s,transform 0.2s;}
  .btn-submit:hover{opacity:0.92;transform:translateY(-1px);}
  .divider{text-align:center;color:#9ca3af;font-size:13px;margin:22px 0;position:relative;}
  .divider::before,.divider::after{content:'';position:absolute;top:50%;width:42%;height:1px;background:#e5e7eb;}
  .divider::before{left:0;}.divider::after{right:0;}
  .bottom-links{text-align:center;font-size:14px;color:#64748b;}
  .bottom-links a{color:#d97706;font-weight:700;text-decoration:none;}
  .bottom-links a:hover{text-decoration:underline;}
  .alert-error{background:#fef2f2;border:1px solid #fecaca;border-left:4px solid #ef4444;color:#b91c1c;padding:12px 16px;border-radius:8px;font-size:14px;margin-bottom:18px;}
  .alert-success{background:#f0fdf4;border:1px solid #bbf7d0;border-left:4px solid #22c55e;color:#15803d;padding:12px 16px;border-radius:8px;font-size:14px;margin-bottom:18px;}
</style>
</head>
<body class="theme-amber" id="appBody">

<div class="theme-float">
  <span>Theme</span>
  <div class="theme-dot dot-purple" onclick="setTheme('purple')"></div>
  <div class="theme-dot dot-blue" onclick="setTheme('blue')"></div>
  <div class="theme-dot dot-green" onclick="setTheme('green')"></div>
  <div class="theme-dot dot-rose" onclick="setTheme('rose')"></div>
  <div class="theme-dot dot-dark" onclick="setTheme('dark')"></div>
</div>

<nav>
  <a href="home" class="nav-brand">EH<span>MS</span></a>
  <div class="nav-links">
    <a href="login.jsp">Login</a>
    <a href="register.jsp">Register</a>
  </div>
</nav>

<div class="main">
  <div class="reset-card">
    <div class="card-header">
      <div class="card-icon">K</div>
      <h1>Reset Password</h1>
      <p>Enter your registered email and choose a new password</p>
    </div>
    <div class="info-box">Enter the email address linked to your account along with a new password. Your password will be updated immediately.</div>
    <% if(request.getAttribute("msg") != null){ %>
      <% if(request.getAttribute("msg").toString().contains("success")){ %>
        <div class="alert-success">${msg}</div>
      <% } else { %>
        <div class="alert-error">${msg}</div>
      <% } %>
    <% } %>
    <form action="reset" method="post">
      <div class="form-group">
        <label>Registered Email</label>
        <div class="input-wrap"><span class="icon">@</span><input type="email" name="email" placeholder="Enter your registered email" required></div>
      </div>
      <div class="form-group">
        <label>New Password</label>
        <div class="input-wrap"><span class="icon">*</span><input type="password" name="password" placeholder="Enter your new password" required></div>
      </div>
      <button type="submit" class="btn-submit">Reset My Password</button>
    </form>
    <div class="divider">or</div>
    <div class="bottom-links">
      <a href="login.jsp">Back to Login</a>&nbsp;&nbsp;|&nbsp;&nbsp;<a href="register.jsp">Create Account</a>
    </div>
  </div>
</div>

<script>
  function setTheme(t){document.getElementById('appBody').className='theme-'+t;document.querySelectorAll('.theme-dot').forEach(d=>d.classList.remove('active'));var el=document.querySelector('.dot-'+t);if(el)el.classList.add('active');localStorage.setItem('ojpms-theme',t);}
  (function(){var s=localStorage.getItem('ojpms-theme');if(s&&s!=='amber')setTheme(s);})();
</script>
</body>
</html>
