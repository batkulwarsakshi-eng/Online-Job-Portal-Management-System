<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%
  if(session.getAttribute("user") == null){ response.sendRedirect("login.jsp"); return; }
  String msg = request.getParameter("msg");
%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="ISO-8859-1">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Applications - EHMS</title>
<style>
  *{margin:0;padding:0;box-sizing:border-box;}
  body{font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif;background:var(--bg,#f0f4ff);min-height:100vh;transition:background 0.3s;}
  body.theme-purple{--bg:#faf5ff;--nav1:#4c1d95;--nav2:#7c3aed;--accent:#7c3aed;--accent-dark:#4c1d95;--accent-light:#ede9fe;--accent-border:#ddd6fe;--accent-text:#c4b5fd;}
  body.theme-blue{--bg:#f0f4ff;--nav1:#1e3a8a;--nav2:#3b82f6;--accent:#3b82f6;--accent-dark:#1e3a8a;--accent-light:#dbeafe;--accent-border:#bfdbfe;--accent-text:#93c5fd;}
  body.theme-green{--bg:#f0fdf4;--nav1:#14532d;--nav2:#16a34a;--accent:#16a34a;--accent-dark:#14532d;--accent-light:#dcfce7;--accent-border:#bbf7d0;--accent-text:#86efac;}
  body.theme-rose{--bg:#fff1f2;--nav1:#9f1239;--nav2:#e11d48;--accent:#e11d48;--accent-dark:#9f1239;--accent-light:#ffe4e6;--accent-border:#fecdd3;--accent-text:#fda4af;}
  body.theme-dark{--bg:#0f172a;--nav1:#0f172a;--nav2:#1e293b;--accent:#6366f1;--accent-dark:#4338ca;--accent-light:#1e1b4b;--accent-border:#312e81;--accent-text:#a5b4fc;}
  .theme-bar{background:var(--accent-light);border-bottom:1px solid var(--accent-border);padding:8px 40px;display:flex;align-items:center;gap:10px;}
  .theme-bar span{font-size:12px;font-weight:700;color:var(--accent-dark);}
  .theme-dot{width:22px;height:22px;border-radius:50%;cursor:pointer;border:2px solid transparent;transition:transform 0.2s,border-color 0.2s;}
  .theme-dot:hover{transform:scale(1.2);}
  .theme-dot.active{border-color:#fff;box-shadow:0 0 0 2px var(--accent);}
  .dot-purple{background:linear-gradient(135deg,#4c1d95,#7c3aed);}
  .dot-blue{background:linear-gradient(135deg,#1e3a8a,#3b82f6);}
  .dot-green{background:linear-gradient(135deg,#14532d,#16a34a);}
  .dot-rose{background:linear-gradient(135deg,#9f1239,#e11d48);}
  .dot-dark{background:linear-gradient(135deg,#0f172a,#6366f1);}
  nav{background:linear-gradient(135deg,var(--nav1),var(--nav2));padding:0 40px;display:flex;justify-content:space-between;align-items:center;height:64px;box-shadow:0 2px 12px rgba(0,0,0,0.2);}
  .nav-brand{color:#fff;font-size:22px;font-weight:800;}
  .nav-brand span{color:var(--accent-text);}
  .nav-right{display:flex;align-items:center;gap:16px;}
  .nav-user{color:var(--accent-text);font-size:14px;font-weight:500;}
  .nav-user strong{color:#fff;}
  .btn-nav{background:rgba(255,255,255,0.15);color:#fff;text-decoration:none;padding:8px 18px;border-radius:7px;font-size:14px;font-weight:600;border:1px solid rgba(255,255,255,0.25);transition:background 0.2s;cursor:pointer;}
  .btn-nav:hover{background:rgba(255,255,255,0.25);}
  .page-header{background:linear-gradient(135deg,var(--nav1),var(--nav2));color:#fff;padding:36px 40px 50px;}
  .page-header-inner{max-width:1000px;margin:0 auto;display:flex;justify-content:space-between;align-items:center;}
  .page-header h1{font-size:28px;font-weight:800;margin-bottom:6px;}
  .page-header p{color:var(--accent-text);font-size:14px;}
  .count-badge{background:rgba(255,255,255,0.15);border:1px solid rgba(255,255,255,0.3);border-radius:12px;padding:16px 28px;text-align:center;}
  .count-badge .num{font-size:36px;font-weight:900;color:#fff;}
  .count-badge .lbl{font-size:12px;color:var(--accent-text);text-transform:uppercase;letter-spacing:1px;}
  .main{max-width:1000px;margin:-24px auto 0;padding:0 20px 60px;}
  .alert-warn{background:#dcfce7;border:1px solid #86efac;border-left:4px solid #16a34a;border-radius:10px;padding:14px 20px;color:#15803d;font-size:14px;font-weight:600;margin-bottom:24px;display:flex;align-items:center;gap:10px;}
  .alert-info{background:#dbeafe;border:1px solid #93c5fd;border-left:4px solid #3b82f6;border-radius:10px;padding:14px 20px;color:#1e40af;font-size:14px;font-weight:600;margin-bottom:24px;display:flex;align-items:center;gap:10px;}
  .card{background:#fff;border-radius:16px;box-shadow:0 4px 24px rgba(0,0,0,0.07);border:1px solid var(--accent-border);overflow:hidden;}
  .card-header{background:var(--accent-light);padding:20px 28px;display:flex;justify-content:space-between;align-items:center;border-bottom:1px solid var(--accent-border);}
  .card-header h3{font-size:16px;font-weight:800;color:var(--accent-dark);}
  .table-wrap{overflow-x:auto;}
  table{width:100%;border-collapse:collapse;}
  thead tr{background:var(--accent-light);}
  thead th{padding:14px 18px;text-align:left;font-size:11px;font-weight:800;color:var(--accent-dark);text-transform:uppercase;letter-spacing:0.8px;border-bottom:2px solid var(--accent-border);}
  tbody tr{border-bottom:1px solid #f1f5f9;transition:background 0.15s;}
  tbody tr:last-child{border-bottom:none;}
  tbody tr:hover{background:var(--accent-light);}
  tbody td{padding:16px 18px;font-size:14px;color:#1e293b;vertical-align:middle;}
  .job-title{font-weight:700;color:#1e293b;}
  .job-desc{font-size:12px;color:#64748b;margin-top:3px;max-width:260px;overflow:hidden;text-overflow:ellipsis;white-space:nowrap;}
  .badge-loc{font-size:12px;color:#64748b;}
  .salary-val{font-weight:700;color:var(--accent-dark);}
  .status-badge{display:inline-block;padding:4px 12px;border-radius:20px;font-size:11px;font-weight:700;text-transform:uppercase;background:#dcfce7;color:#15803d;border:1px solid #bbf7d0;}
  .btn-withdraw{background:linear-gradient(135deg,#9f1239,#e11d48);color:#fff;border:none;padding:7px 16px;border-radius:7px;font-size:12px;font-weight:700;cursor:pointer;transition:transform 0.2s;}
  .btn-withdraw:hover{transform:translateY(-1px);}
  .empty-state{padding:60px 20px;text-align:center;}
  .empty-icon{font-size:52px;margin-bottom:16px;}
  .empty-state h3{font-size:18px;font-weight:700;color:#374151;margin-bottom:8px;}
  .empty-state p{color:#9ca3af;font-size:14px;margin-bottom:20px;}
  .btn-browse{display:inline-block;background:linear-gradient(135deg,var(--accent-dark),var(--accent));color:#fff;text-decoration:none;padding:12px 28px;border-radius:9px;font-size:14px;font-weight:700;transition:transform 0.2s;}
  .btn-browse:hover{transform:translateY(-2px);}
  .btn-back-link{display:inline-block;margin-top:24px;color:var(--accent);font-weight:600;text-decoration:none;font-size:14px;}
  /* Withdraw confirm modal */
  .modal-overlay{display:none;position:fixed;inset:0;background:rgba(0,0,0,0.45);z-index:1000;align-items:center;justify-content:center;}
  .modal-overlay.open{display:flex;}
  .modal-box{background:#fff;border-radius:16px;padding:36px;max-width:420px;width:90%;text-align:center;box-shadow:0 20px 60px rgba(0,0,0,0.25);animation:popIn 0.2s ease;}
  @keyframes popIn{from{transform:scale(0.9);opacity:0;}to{transform:scale(1);opacity:1;}}
  .modal-icon{font-size:44px;margin-bottom:14px;}
  .modal-box h3{font-size:20px;font-weight:800;color:#1e293b;margin-bottom:8px;}
  .modal-box p{color:#64748b;font-size:14px;margin-bottom:28px;}
  .modal-actions{display:flex;gap:12px;justify-content:center;}
  .btn-confirm-wd{background:linear-gradient(135deg,#9f1239,#e11d48);color:#fff;padding:11px 28px;border-radius:9px;font-size:14px;font-weight:700;border:none;cursor:pointer;}
  .btn-cancel-wd{background:#f3f4f6;color:#374151;padding:11px 28px;border-radius:9px;font-size:14px;font-weight:600;border:none;cursor:pointer;}
</style>
</head>
<body class="theme-blue" id="appBody">

<div class="theme-bar">
  <span>Theme:</span>
  <div class="theme-dot dot-purple" onclick="setTheme('purple')"></div>
  <div class="theme-dot dot-blue active" onclick="setTheme('blue')"></div>
  <div class="theme-dot dot-green" onclick="setTheme('green')"></div>
  <div class="theme-dot dot-rose" onclick="setTheme('rose')"></div>
  <div class="theme-dot dot-dark" onclick="setTheme('dark')"></div>
</div>

<nav>
  <div class="nav-brand">EH<span>MS</span></div>
  <div class="nav-right">
    <span class="nav-user">Hello, <strong>${user.name}</strong></span>
    <a href="viewjob" class="btn-nav">Browse Jobs</a>
    <a href="user-dashboard.jsp" class="btn-nav">Dashboard</a>
    <a href="logout" class="btn-nav" onclick="return confirmLogout()">Logout</a>
  </div>
</nav>

<div class="page-header">
  <div class="page-header-inner">
    <div>
      <h1>My Applications</h1>
      <p>Track all jobs you have applied to and withdraw if needed</p>
    </div>
    <div class="count-badge">
      <div class="num">${applications.size()}</div>
      <div class="lbl">Total Applied</div>
    </div>
  </div>
</div>

<div class="main">
  <% if("withdrawn".equals(msg)){ %>
    <div class="alert-warn">&#10003; Application withdrawn successfully.</div>
  <% } %>

  <div class="card">
    <div class="card-header">
      <h3>Applications (${applications.size()})</h3>
    </div>
    <div class="table-wrap">
      <c:choose>
        <c:when test="${empty applications}">
          <div class="empty-state">
            <div class="empty-icon">&#128196;</div>
            <h3>No Applications Yet</h3>
            <p>You haven't applied to any jobs. Start browsing and apply today!</p>
            <a href="viewjob" class="btn-browse">Browse Jobs</a>
          </div>
        </c:when>
        <c:otherwise>
          <table>
            <thead>
              <tr>
                <th>#</th>
                <th>Job Title</th>
                <th>Location</th>
                <th>Salary</th>
                <th>Status</th>
                <th>Action</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach var="app" items="${applications}">
                <tr>
                  <td>${app.id}</td>
                  <td>
                    <div class="job-title">${app.job.title}</div>
                    <div class="job-desc">${app.job.description}</div>
                  </td>
                  <td><span class="badge-loc">&#128205; ${app.job.location}</span></td>
                  <td><span class="salary-val">&#8377; ${app.job.salary} LPA</span></td>
                  <td><span class="status-badge">${app.status}</span></td>
                  <td>
                    <button class="btn-withdraw" onclick="confirmWithdraw(${app.job.id}, '${app.job.title}')">
                      Withdraw
                    </button>
                  </td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
  <a href="user-dashboard.jsp" class="btn-back-link">&#8592; Back to Dashboard</a>
</div>

<!-- Withdraw Confirm Modal -->
<div class="modal-overlay" id="withdrawModal">
  <div class="modal-box">
    <div class="modal-icon">&#9888;</div>
    <h3>Withdraw Application?</h3>
    <p id="withdrawMsg">This will remove your application permanently.</p>
    <div class="modal-actions">
      <button class="btn-confirm-wd" id="confirmWdBtn">Yes, Withdraw</button>
      <button class="btn-cancel-wd" onclick="closeWdModal()">Cancel</button>
    </div>
  </div>
</div>

<script>
  function setTheme(t){document.getElementById('appBody').className='theme-'+t;document.querySelectorAll('.theme-dot').forEach(d=>d.classList.remove('active'));document.querySelector('.dot-'+t).classList.add('active');localStorage.setItem('ojpms-theme',t);}
  (function(){var s=localStorage.getItem('ojpms-theme')||'blue';setTheme(s);})();

  function confirmWithdraw(jobId, title) {
    document.getElementById('withdrawMsg').textContent = 'Are you sure you want to withdraw your application for "' + title + '"?';
    document.getElementById('confirmWdBtn').onclick = function(){ window.location.href = 'withdraw?jobId=' + jobId; };
    document.getElementById('withdrawModal').classList.add('open');
  }
  function closeWdModal(){ document.getElementById('withdrawModal').classList.remove('open'); }
  document.getElementById('withdrawModal').addEventListener('click', function(e){ if(e.target===this) closeWdModal(); });

  function confirmLogout(){ return confirm('Are you sure you want to logout?'); }
</script>
</body>
</html>
