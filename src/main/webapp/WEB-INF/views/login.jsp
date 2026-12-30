<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Login - Gated Community Complaint Tracker</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
<style>
  :root {
    --pf-navy: #0B1D3A;
    --pf-blue: #0F4C81;
    --pf-teal: #0E7C7B;
    --pf-emerald: #1B998B;
    --pf-gold: #D4AF37;
    --pf-bg: #F2F7F7;
    --pf-border: #D6E4E5;
  }

  body {
    min-height: 100vh;
    background:
      radial-gradient(circle at 15% 20%, rgba(14, 124, 123, 0.14), transparent 40%),
      radial-gradient(circle at 85% 80%, rgba(212, 175, 55, 0.12), transparent 35%),
      var(--pf-bg);
    font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 2rem 1rem;
  }

  .auth-shell {
    width: 100%;
    max-width: 940px;
    border-radius: 22px;
    overflow: hidden;
    background: #ffffff;
    border: 1px solid var(--pf-border);
    box-shadow: 0 24px 60px rgba(11, 29, 58, 0.16);
  }

  .brand-panel {
    position: relative;
    background: linear-gradient(155deg, var(--pf-navy) 0%, var(--pf-blue) 45%, var(--pf-teal) 82%, var(--pf-emerald) 100%);
    color: #ffffff;
    padding: 3rem 2.5rem;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    overflow: hidden;
  }

  .brand-panel::before {
    content: "";
    position: absolute;
    width: 280px;
    height: 280px;
    border-radius: 50%;
    right: -95px;
    bottom: -85px;
    background: radial-gradient(circle, rgba(212, 175, 55, 0.35) 0%, rgba(27, 153, 139, 0.25) 45%, transparent 72%);
    border: 1.5px solid rgba(212, 175, 55, 0.28);
    pointer-events: none;
  }

  .brand-panel::after {
    content: "";
    position: absolute;
    width: 160px;
    height: 160px;
    border-radius: 50%;
    right: -35px;
    bottom: -25px;
    background: radial-gradient(circle, rgba(11, 29, 58, 0.55) 0%, rgba(15, 76, 129, 0.25) 55%, transparent 75%);
    pointer-events: none;
  }

  .brand-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    padding: 6px 14px;
    border-radius: 999px;
    font-size: 0.78rem;
    letter-spacing: 0.04em;
    text-transform: uppercase;
    font-weight: 600;
    background: rgba(255, 255, 255, 0.12);
    border: 1px solid rgba(212, 175, 55, 0.55);
    color: #F7E8A4;
    width: fit-content;
  }

  .brand-title {
    font-weight: 700;
    line-height: 1.2;
    font-size: 1.85rem;
    margin-top: 1.25rem;
  }

  .gold-divider {
    width: 52px;
    height: 3px;
    border-radius: 2px;
    background: linear-gradient(90deg, var(--pf-gold), var(--pf-emerald));
    margin: 1rem 0 1.25rem;
  }

  .feature-item {
    display: flex;
    align-items: center;
    gap: 12px;
    font-size: 0.92rem;
    color: rgba(255, 255, 255, 0.9);
    margin-bottom: 0.85rem;
  }

  .feature-icon {
    width: 34px;
    height: 34px;
    border-radius: 10px;
    background: rgba(212, 175, 55, 0.16);
    border: 1px solid rgba(212, 175, 55, 0.35);
    color: #F7E8A4;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    flex-shrink: 0;
  }

  .form-panel {
    padding: 3rem 2.75rem;
    background: #ffffff;
  }

  .form-heading {
    color: var(--pf-navy);
    font-weight: 700;
    font-size: 1.65rem;
  }

  .form-label {
    color: var(--pf-navy);
    font-weight: 600;
    font-size: 0.88rem;
    margin-bottom: 0.4rem;
  }

  .input-group-text {
    background: #F4F9F9;
    border-color: var(--pf-border);
    color: var(--pf-teal);
  }

  .form-control {
    border-color: var(--pf-border);
    padding: 0.65rem 0.85rem;
    font-size: 0.95rem;
  }

  .form-control:focus {
    border-color: var(--pf-teal);
    box-shadow: 0 0 0 0.22rem rgba(14, 124, 123, 0.18);
  }

  .btn-peacock {
    background: linear-gradient(135deg, var(--pf-blue) 0%, var(--pf-teal) 100%);
    border: none;
    color: #ffffff;
    font-weight: 600;
    padding: 0.72rem 1rem;
    border-radius: 10px;
    transition: transform 0.15s ease, box-shadow 0.15s ease, filter 0.15s ease;
  }

  .btn-peacock:hover {
    color: #ffffff;
    filter: brightness(1.06);
    transform: translateY(-1px);
    box-shadow: 0 10px 22px rgba(14, 124, 123, 0.28);
  }

  .toggle-pw {
    border-color: var(--pf-border);
    background: #F4F9F9;
    color: var(--pf-blue);
  }

  .toggle-pw:hover {
    background: #E7F2F2;
    color: var(--pf-navy);
  }

  .register-link {
    color: var(--pf-teal);
    font-weight: 600;
    text-decoration: none;
    border-bottom: 1.5px solid rgba(212, 175, 55, 0.65);
    padding-bottom: 1px;
  }

  .register-link:hover {
    color: var(--pf-blue);
    border-bottom-color: var(--pf-blue);
  }

  .alert-peacock-success {
    background: #E8F7F4;
    border: 1px solid #A7DED3;
    color: #0E584F;
  }

  .alert-peacock-error {
    background: #FDF2F2;
    border: 1px solid #F3C4C4;
    color: #8A1F1F;
  }
</style>
</head>
<body>
  <div class="auth-shell row g-0">
    <!-- Left Branding Panel -->
    <div class="col-md-5 brand-panel">
      <div>
        <span class="brand-badge">
          <i class="bi bi-feather2"></i>
          Resident &amp; President Portal
        </span>
        <h2 class="brand-title">Gated Community<br />Complaint Tracker</h2>
        <div class="gold-divider"></div>
        <p class="small mb-4" style="color: rgba(255,255,255,0.82); line-height: 1.6;">
          Report issues in your block, track real-time status updates, and stay connected with your community president—all in one place.
        </p>

        
      </div>
    </div>

    <!-- Right Form Panel -->
    <div class="col-md-7 form-panel d-flex flex-column justify-content-center">
      <div class="mb-4">
        <h3 class="form-heading mb-1">Welcome back</h3>
        <p class="text-muted small mb-0">Sign in to manage or track your community complaints.</p>
      </div>

      <%
        String errorMessage = (String) request.getAttribute("errorMessage");
        String successMessage = (String) request.getAttribute("successMessage");

        if (errorMessage != null && !errorMessage.isBlank()) {
      %>
        <div class="alert alert-peacock-error d-flex align-items-center gap-2 py-2 px-3 small rounded-3 mb-3" role="alert">
          <i class="bi bi-exclamation-circle-fill"></i>
          <span><%= errorMessage %></span>
        </div>
      <%
        }

        if (successMessage != null && !successMessage.isBlank()) {
      %>
        <div class="alert alert-peacock-success d-flex align-items-center gap-2 py-2 px-3 small rounded-3 mb-3" role="alert">
          <i class="bi bi-check-circle-fill"></i>
          <span><%= successMessage %></span>
        </div>
      <%
        }
      %>

      <form action="${pageContext.request.contextPath}/login" method="post">
        <div class="mb-3">
          <label for="email" class="form-label">Email Address</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-envelope"></i></span>
            <input type="email" id="email" name="email" class="form-control" placeholder="you@example.com" required />
          </div>
        </div>

        <div class="mb-4">
          <label for="password" class="form-label">Password</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-lock"></i></span>
            <input type="password" id="password" name="password" class="form-control" placeholder="Enter your password" required />
            <button type="button" class="btn toggle-pw" id="togglePw" aria-label="Toggle password visibility">
              <i class="bi bi-eye"></i>
            </button>
          </div>
        </div>

        <button type="submit" class="btn btn-peacock w-100">
          <i class="bi bi-box-arrow-in-right me-1"></i> Login
        </button>
      </form>

      <p class="text-center text-muted small mt-4 mb-0">
        New resident?
        <a href="${pageContext.request.contextPath}/register" class="register-link ms-1">Create an account</a>
      </p>
    </div>
  </div>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
  <script>
    const pwInput = document.getElementById('password');
    const toggleBtn = document.getElementById('togglePw');
    toggleBtn.addEventListener('click', () => {
      const show = pwInput.type === 'password';
      pwInput.type = show ? 'text' : 'password';
      toggleBtn.innerHTML = show ? '<i class="bi bi-eye-slash"></i>' : '<i class="bi bi-eye"></i>';
    });
  </script>
</body>
</html>