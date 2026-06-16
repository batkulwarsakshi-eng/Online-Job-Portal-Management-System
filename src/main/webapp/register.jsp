<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" isELIgnored="false"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register - EHMS</title>
<style>
  *{margin:0;padding:0;box-sizing:border-box;}
  body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:linear-gradient(135deg,var(--g1,#1e3a8a) 0%,var(--g2,#2563eb) 50%,var(--g3,#0ea5e9) 100%);min-height:100vh;display:flex;flex-direction:column;transition:all 0.3s;}
  body.theme-purple{--g1:#4c1d95;--g2:#6d28d9;--g3:#7c3aed;--acc:#4c1d95;}
  body.theme-blue{--g1:#1e3a8a;--g2:#2563eb;--g3:#0ea5e9;--acc:#1e3a8a;}
  body.theme-green{--g1:#14532d;--g2:#15803d;--g3:#059669;--acc:#14532d;}
  body.theme-rose{--g1:#9f1239;--g2:#be123c;--g3:#e11d48;--acc:#9f1239;}
  body.theme-dark{--g1:#0f172a;--g2:#1e293b;--g3:#334155;--acc:#4338ca;}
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
  .main{flex:1;display:flex;align-items:center;justify-content:center;padding:40px 20px;}
  .register-card{background:#fff;border-radius:18px;width:100%;max-width:540px;padding:50px 48px;box-shadow:0 24px 60px rgba(0,0,0,0.25);}
  .form-header{text-align:center;margin-bottom:34px;}
  .logo-circle{width:70px;height:70px;background:linear-gradient(135deg,var(--g1,#1e3a8a),var(--g2,#2563eb));border-radius:50%;display:flex;align-items:center;justify-content:center;margin:0 auto 16px;color:#fff;font-size:26px;font-weight:900;}
  .form-header h1{font-size:26px;font-weight:800;color:#1e293b;}
  .form-header p{color:#64748b;font-size:14px;margin-top:6px;}
  .form-group{margin-bottom:20px;}
  .form-group label{display:block;font-size:12px;font-weight:600;color:#374151;margin-bottom:7px;text-transform:uppercase;letter-spacing:0.5px;}
  .input-wrap{position:relative;}
  .input-wrap .icon{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:#9ca3af;font-size:15px;font-weight:700;}
  .input-wrap input,.input-wrap select{width:100%;padding:13px 14px 13px 42px;border:2px solid #e5e7eb;border-radius:9px;font-size:15px;color:#1e293b;outline:none;transition:border-color 0.2s;background:#f9fafb;appearance:none;}
  .input-wrap input:focus,.input-wrap select:focus{border-color:var(--g2,#2563eb);background:#fff;}
  .role-label{font-size:12px;font-weight:600;color:#374151;margin-bottom:10px;text-transform:uppercase;letter-spacing:0.5px;}
  .role-cards{display:flex;gap:14px;margin-bottom:20px;}
  .role-card{flex:1;border:2px solid #e5e7eb;border-radius:10px;padding:16px 12px;text-align:center;cursor:pointer;transition:all 0.2s;background:#f9fafb;position:relative;}
  .role-card input[type="radio"]{position:absolute;opacity:0;width:0;height:0;}
  .role-card:hover{border-color:#3b82f6;background:#eff6ff;}
  .role-card.selected{border-color:#1d4ed8;background:#eff6ff;}
  .role-icon{width:42px;height:42px;border-radius:10px;display:flex;align-items:center;justify-content:center;margin:0 auto 10px;font-size:18px;font-weight:900;}
  .role-card-seeker .role-icon{background:#dbeafe;color:#1d4ed8;}
  .role-card-recruiter .role-icon{background:#ede9fe;color:#7c3aed;}
  .role-card h4{font-size:13px;font-weight:700;color:#1e293b;margin-bottom:4px;}
  .role-card p{font-size:11px;color:#64748b;}
  .btn-submit{width:100%;padding:15px;background:linear-gradient(135deg,var(--g1,#1e3a8a),var(--g2,#2563eb));color:#fff;border:none;border-radius:9px;font-size:16px;font-weight:700;cursor:pointer;margin-top:8px;transition:opacity 0.2s,transform 0.2s;}
  .btn-submit:hover{opacity:0.92;transform:translateY(-1px);}
  .login-link{text-align:center;font-size:14px;color:#64748b;margin-top:20px;}
  .login-link a{color:#1d4ed8;font-weight:700;text-decoration:none;}
  .login-link a:hover{text-decoration:underline;}
</style>
</head>
<body class="theme-blue" id="appBody">

<div class="theme-float">
  <span>Theme</span>
  <div class="theme-dot dot-purple" onclick="setTheme('purple')"></div>
  <div class="theme-dot dot-blue active" onclick="setTheme('blue')"></div>
  <div class="theme-dot dot-green" onclick="setTheme('green')"></div>
  <div class="theme-dot dot-rose" onclick="setTheme('rose')"></div>
  <div class="theme-dot dot-dark" onclick="setTheme('dark')"></div>
</div>

<nav>
  <a href="home" class="nav-brand">EH<span>MS</span></a>
  <div class="nav-links">
    <a href="home">Home</a>
    <a href="login.jsp">Login</a>
  </div>
</nav>

<div class="main">
  <div class="register-card">
    <div class="form-header">
      <div class="logo-circle">R</div>
      <h1>Create Account</h1>
      <p>Join EHMS and start your journey today</p>
    </div>
    <form action="register" method="post">
      <div class="form-group">
        <label>Full Name</label>
        <div class="input-wrap"><span class="icon">N</span><input type="text" name="name" placeholder="Enter your full name" required></div>
      </div>
      <div class="form-group">
        <label>Email Address</label>
        <div class="input-wrap"><span class="icon">@</span><input type="email" name="email" placeholder="Enter your email" required></div>
      </div>
      <div class="form-group">
        <label>Password</label>
        <div class="input-wrap"><span class="icon">*</span><input type="password" name="password" placeholder="Create a strong password" required></div>
      </div>
      <div class="role-label">Select Your Role</div>
      <div class="role-cards">
        <label class="role-card role-card-seeker" id="card-seeker" onclick="selectRole('JOB_SEEKER')">
          <input type="radio" name="role" value="JOB_SEEKER" id="role-seeker" checked>
          <div class="role-icon">J</div>
          <h4>Job Seeker</h4>
          <p>Find and apply to jobs</p>
        </label>
        <label class="role-card role-card-recruiter" id="card-recruiter" onclick="selectRole('RECRUITER')">
          <input type="radio" name="role" value="RECRUITER" id="role-recruiter">
          <div class="role-icon">R</div>
          <h4>Recruiter</h4>
          <p>Post jobs and hire talent</p>
        </label>
      </div>
      <button type="submit" class="btn-submit">Create Account</button>
    </form>
    <div class="login-link">Already have an account? <a href="login.jsp">Login here</a></div>
  </div>
</div>

<script>
  function setTheme(t){document.getElementById('appBody').className='theme-'+t;document.querySelectorAll('.theme-dot').forEach(d=>d.classList.remove('active'));document.querySelector('.dot-'+t).classList.add('active');localStorage.setItem('ojpms-theme',t);}
  (function(){var s=localStorage.getItem('ojpms-theme')||'blue';setTheme(s);})();
  function selectRole(v){
    document.getElementById('card-seeker').classList.remove('selected');
    document.getElementById('card-recruiter').classList.remove('selected');
    if(v==='JOB_SEEKER'){document.getElementById('card-seeker').classList.add('selected');document.getElementById('role-seeker').checked=true;}
    else{document.getElementById('card-recruiter').classList.add('selected');document.getElementById('role-recruiter').checked=true;}
  }
  document.addEventListener('DOMContentLoaded',function(){selectRole('JOB_SEEKER');});
</script>
</body>
</html>
