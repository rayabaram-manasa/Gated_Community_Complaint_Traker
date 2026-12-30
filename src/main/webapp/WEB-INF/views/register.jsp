<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Register - Gated Community Complaint Tracker</title>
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
    max-width: 1060px;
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
    padding: 3rem 2.25rem;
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
    font-size: 1.8rem;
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
    font-size: 0.9rem;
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
    padding: 2.5rem 2.75rem;
    background: #ffffff;
  }

  .form-heading {
    color: var(--pf-navy);
    font-weight: 700;
    font-size: 1.6rem;
  }

  .section-label {
    font-size: 0.74rem;
    font-weight: 700;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--pf-teal);
    display: flex;
    align-items: center;
    gap: 8px;
    margin-bottom: 0.75rem;
    margin-top: 0.5rem;
  }

  .section-label::after {
    content: "";
    flex: 1;
    height: 1px;
    background: var(--pf-border);
  }

  .form-label {
    color: var(--pf-navy);
    font-weight: 600;
    font-size: 0.84rem;
    margin-bottom: 0.35rem;
  }

  .input-group-text {
    background: #F4F9F9;
    border-color: var(--pf-border);
    color: var(--pf-teal);
  }

  .form-control,
  .form-select {
    border-color: var(--pf-border);
    padding: 0.6rem 0.8rem;
    font-size: 0.92rem;
  }

  .form-control:focus,
  .form-select:focus {
    border-color: var(--pf-teal);
    box-shadow: 0 0 0 0.22rem rgba(14, 124, 123, 0.18);
  }

  .secret-key-box {
    background: #FAF8EE;
    border: 1px dashed rgba(212, 175, 55, 0.85);
    border-radius: 12px;
    padding: 0.9rem 1rem;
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

  .auth-link {
    color: var(--pf-teal);
    font-weight: 600;
    text-decoration: none;
    border-bottom: 1.5px solid rgba(212, 175, 55, 0.65);
    padding-bottom: 1px;
  }

  .auth-link:hover {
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
    <div class="col-lg-4 brand-panel">
      <div>
        <span class="brand-badge">
          <i class="bi bi-feather2"></i>
          New Member Onboarding
        </span>
        <h2 class="brand-title">Join Your<br />Community Portal</h2>
        <div class="gold-divider"></div>
        <p class="small mb-4" style="color: rgba(255,255,255,0.82); line-height: 1.6;">
          Create your account to raise maintenance requests, follow live updates, and stay in sync with your block president.
        </p>

              </div>

      <p class="small mb-0 position-relative" style="color: rgba(255,255,255,0.65); z-index: 1;">
        Gated Community Complaint Tracker
      </p>
    </div>

    <!-- Right Form Panel -->
    <div class="col-lg-8 form-panel">
      <div class="mb-3">
        <h3 class="form-heading mb-1">Create Account</h3>
        <p class="text-muted small mb-0">Fill in your details below to get started.</p>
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

      <form action="${pageContext.request.contextPath}/register" method="post">
        <div class="section-label">Personal Details</div>

        <div class="mb-3">
          <label for="name" class="form-label">Full Name</label>
          <div class="input-group">
            <span class="input-group-text"><i class="bi bi-person"></i></span>
            <input type="text" id="name" name="name" class="form-control" placeholder="Enter your full name" required />
          </div>
        </div>

        <div class="row">
          <div class="col-md-6 mb-3">
            <label for="email" class="form-label">Email Address</label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-envelope"></i></span>
              <input type="email" id="email" name="email" class="form-control" placeholder="you@example.com" required />
            </div>
          </div>
          <div class="col-md-6 mb-3">
            <label for="password" class="form-label">Password</label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-lock"></i></span>
              <input type="password" id="password" name="password" class="form-control" placeholder="Enter password" required />
              <button type="button" class="btn toggle-pw" id="togglePw" aria-label="Toggle password visibility">
                <i class="bi bi-eye"></i>
              </button>
            </div>
          </div>
        </div>

        <div class="row">
          <div class="col-md-6 mb-3">
            <label for="phoneNumber" class="form-label">Phone Number</label>
            <div class="input-group">
              <span class="input-group-text"><i class="bi bi-telephone"></i></span>
              <input type="text" id="phoneNumber" name="phoneNumber" class="form-control" placeholder="10-digit number" required />
            </div>
          </div>
          <div class="col-md-6 mb-3">
            <label for="gender" class="form-label">Gender</label>
            <select id="gender" name="gender" class="form-select" required>
              <option value="" selected disabled>Select gender</option>
              <option value="Female">Female</option>
              <option value="Male">Male</option>
              <option value="Other">Other</option>
            </select>
          </div>
        </div>

        <div class="section-label">Residence Details</div>

        <div class="row">
          <div class="col-md-4 mb-3">
            <label for="block" class="form-label">Block</label>
            <input type="text" id="block" name="block" class="form-control" placeholder="e.g. A" required />
          </div>
          <div class="col-md-4 mb-3">
            <label for="floorNumber" class="form-label">Floor Number</label>
            <input type="text" id="floorNumber" name="floorNumber" class="form-control" placeholder="e.g. 2" required />
          </div>
          <div class="col-md-4 mb-3">
            <label for="flatNumber" class="form-label">Flat Number</label>
            <input type="text" id="flatNumber" name="flatNumber" class="form-control" placeholder="e.g. 201" required />
          </div>
        </div>

        <div class="section-label">Access &amp; Role</div>

        <div class="row">
          <div class="col-md-6 mb-3">
            <label for="parking" class="form-label">Do you have parking?</label>
            <select id="parking" name="parking" class="form-select" required>
              <option value="Yes">Yes</option>
              <option value="No">No</option>
            </select>
          </div>
          <div class="col-md-6 mb-3">
  <label class="form-label">Role</label>
  <input type="text" class="form-control bg-light" value="RESIDENT" readonly>
  <input type="hidden" name="role" value="RESIDENT">
</div>
        </div>

        <div class="mb-3 secret-key-box" id="secretKeyGroup">
          <label for="secretKey" class="form-label">
            <i class="bi bi-key-fill me-1" style="color: var(--pf-gold);"></i> Resident Secret Key
          </label>
          <input type="text" id="secretKey" name="secretKey" class="form-control" placeholder="Enter community secret key" />
          <div class="form-text mt-1">Required for resident registration to verify community membership.</div>
        </div>

        <button type="submit" class="btn btn-peacock w-100 mt-2">
          <i class="bi bi-person-plus me-1"></i> Register
        </button>
      </form>

      <p class="text-center text-muted small mt-3 mb-0">
        Already have an account?
        <a href="${pageContext.request.contextPath}/login" class="auth-link ms-1">Login here</a>
      </p>
    </div>
  </div>

  <script>
    function toggleSecretKey() {
      const role = document.getElementById("role").value;
      const group = document.getElementById("secretKeyGroup");
      const input = document.getElementById("secretKey");
      if (role === "RESIDENT") {
        group.style.display = "block";
        input.required = true;
      } else {
        group.style.display = "none";
        input.required = false;
        input.value = "";
      }
    }
    toggleSecretKey();

    const pwInput = document.getElementById('password');
    const toggleBtn = document.getElementById('togglePw');
    toggleBtn.addEventListener('click', () => {
      const show = pwInput.type === 'password';
      pwInput.type = show ? 'text' : 'password';
      toggleBtn.innerHTML = show ? '<i class="bi bi-eye-slash"></i>' : '<i class="bi bi-eye"></i>';
    });
  </script>
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>