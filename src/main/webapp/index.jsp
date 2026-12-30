<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Gated Community Complaint Tracker</title>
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
      display: flex;
      flex-direction: column;
      background-color: var(--pf-bg);
      color: #1F2D3D;
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
    }

    /* Navbar matching dash-header */
    .navbar-pf {
      background: linear-gradient(90deg, var(--pf-navy) 0%, var(--pf-blue) 55%, var(--pf-teal) 100%);
      border-bottom: 2px solid var(--pf-gold);
    }

    .brand-icon {
      width: 34px;
      height: 34px;
      border-radius: 9px;
      background: rgba(255, 255, 255, 0.14);
      border: 1px solid rgba(212, 175, 55, 0.65);
      color: #F7E8A4;
      display: inline-flex;
      align-items: center;
      justify-content: center;
    }

    .btn-nav-outline {
      border: 1px solid rgba(255, 255, 255, 0.45);
      color: #ffffff;
      border-radius: 8px;
      font-weight: 500;
    }

    .btn-nav-outline:hover {
      background: rgba(255, 255, 255, 0.15);
      border-color: var(--pf-gold);
      color: #ffffff;
    }

    .btn-nav-gold {
      background: var(--pf-gold);
      border: 1px solid var(--pf-gold);
      color: var(--pf-navy);
      border-radius: 8px;
      font-weight: 600;
    }

    .btn-nav-gold:hover {
      background: #E2C155;
      color: var(--pf-navy);
    }

    /* Hero Panel */
    .hero-card {
      background: linear-gradient(135deg, var(--pf-navy) 0%, var(--pf-blue) 52%, var(--pf-teal) 100%);
      color: #ffffff;
      border-radius: 18px;
      padding: 3rem 2.75rem;
      box-shadow: 0 14px 36px rgba(11, 29, 58, 0.14);
    }

    .hero-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 4px 12px;
      border-radius: 999px;
      font-size: 0.76rem;
      font-weight: 600;
      letter-spacing: 0.04em;
      text-transform: uppercase;
      background: rgba(255, 255, 255, 0.12);
      border: 1px solid rgba(212, 175, 55, 0.65);
      color: #F7E8A4;
    }

    .gold-rule {
      width: 52px;
      height: 3px;
      border-radius: 2px;
      background: linear-gradient(90deg, var(--pf-gold), var(--pf-emerald));
      margin: 1rem 0 1.25rem;
    }

    .btn-peacock-light {
      background: #ffffff;
      color: var(--pf-navy);
      border: none;
      font-weight: 600;
      border-radius: 10px;
      padding: 0.65rem 1.4rem;
    }

    .btn-peacock-light:hover {
      background: #F7E8A4;
      color: var(--pf-navy);
    }

    .btn-peacock-ghost {
      background: rgba(255, 255, 255, 0.12);
      color: #ffffff;
      border: 1px solid rgba(255, 255, 255, 0.45);
      font-weight: 600;
      border-radius: 10px;
      padding: 0.65rem 1.4rem;
    }

    .btn-peacock-ghost:hover {
      background: rgba(255, 255, 255, 0.22);
      border-color: var(--pf-gold);
      color: #ffffff;
    }

    /* Info Summary Card inside Hero */
    .summary-box {
      background: rgba(255, 255, 255, 0.1);
      border: 1px solid rgba(212, 175, 55, 0.35);
      border-radius: 14px;
      padding: 1.5rem;
    }

    .summary-row {
      display: flex;
      align-items: center;
      gap: 12px;
      padding: 0.55rem 0;
      border-bottom: 1px solid rgba(255, 255, 255, 0.12);
      font-size: 0.9rem;
      color: rgba(255, 255, 255, 0.92);
    }

    .summary-row:last-child {
      border-bottom: none;
      padding-bottom: 0;
    }

    /* Step Cards */
    .pf-card {
      background: #ffffff;
      border: 1px solid var(--pf-border);
      border-radius: 16px;
      padding: 1.5rem;
      height: 100%;
      box-shadow: 0 6px 20px rgba(11, 29, 58, 0.05);
      border-top: 3px solid var(--pf-teal);
    }

    .pf-card.card-blue { border-top-color: var(--pf-blue); }
    .pf-card.card-gold { border-top-color: var(--pf-gold); }
    .pf-card.card-emerald { border-top-color: var(--pf-emerald); }

    .step-badge {
      width: 36px;
      height: 36px;
      border-radius: 10px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-weight: 700;
      font-size: 0.95rem;
      margin-bottom: 0.9rem;
    }

    .step-blue { background: #E7F0FA; color: var(--pf-blue); }
    .step-gold { background: #FDF4DA; color: #8A6A08; }
    .step-emerald { background: #E4F5F2; color: #0E685C; }

    /* Status Legend Chips */
    .status-chip {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 0.3rem 0.75rem;
      border-radius: 999px;
      font-size: 0.76rem;
      font-weight: 700;
    }

    .chip-open { background: #FDF4DA; color: #8A6A08; border: 1px solid #EBD17C; }
    .chip-progress { background: #E7F0FA; color: var(--pf-blue); border: 1px solid #B5D0EC; }
    .chip-resolved { background: #E4F5F2; color: #0E685C; border: 1px solid #A4DDD3; }

    footer {
      margin-top: auto;
      background: #ffffff;
      border-top: 1px solid var(--pf-border);
    }
  </style>
</head>
<body>

  <!-- Navbar -->
  <nav class="navbar navbar-dark navbar-pf py-3">
    <div class="container" style="max-width: 1120px;">
      <a class="navbar-brand d-flex align-items-center gap-2 fw-semibold mb-0"
         href="${pageContext.request.contextPath}/">
        <span class="brand-icon"><i class="bi bi-building"></i></span>
        <span>Gated Community Tracker</span>
      </a>
      <div class="d-flex gap-2">
        <a href="${pageContext.request.contextPath}/login" class="btn btn-nav-outline btn-sm px-3 py-2">
          Login
        </a>
        <a href="${pageContext.request.contextPath}/register" class="btn btn-nav-gold btn-sm px-3 py-2">
          Register
        </a>
      </div>
    </div>
  </nav>

  <!-- Main Content -->
  <main class="container py-5" style="max-width: 1120px;">

    <!-- Hero Banner -->
    <div class="hero-card mb-5">
      <div class="row align-items-center g-4">
        <div class="col-lg-7">
          <span class="hero-pill">
            <i class="bi bi-shield-check"></i> Blocks A, B &amp; C Portal
          </span>
          <h1 class="fw-bold mt-3 mb-2" style="line-height: 1.2;">
            Community complaints,<br />tracked clearly from start to finish
          </h1>
          <div class="gold-rule"></div>
          <p class="mb-4" style="color: rgba(255,255,255,0.85); max-width: 520px; font-size: 1rem;">
            A unified portal for residents to raise maintenance issues and for block presidents
            to manage and update complaints scoped strictly to their own block.
          </p>
          <div class="d-flex flex-wrap gap-2">
            <a href="${pageContext.request.contextPath}/login" class="btn btn-peacock-light">
              <i class="bi bi-box-arrow-in-right me-1"></i> Login to Portal
            </a>
            <a href="${pageContext.request.contextPath}/register" class="btn btn-peacock-ghost">
              <i class="bi bi-person-plus me-1"></i> Create Account
            </a>
          </div>
        </div>

        <div class="col-lg-5">
          <div class="summary-box">
            <div class="small text-uppercase fw-bold mb-2" style="color: #F7E8A4; letter-spacing: 0.06em;">
              Portal Highlights
            </div>
            <div class="summary-row">
              <i class="bi bi-wrench-adjustable" style="color: #F7E8A4;"></i>
              <span>Plumbing, Electrical, Security &amp; Cleanliness</span>
            </div>
            <div class="summary-row">
              <i class="bi bi-person-check" style="color: #F7E8A4;"></i>
              <span>Residents manage &amp; edit only their own tickets</span>
            </div>
            <div class="summary-row">
              <i class="bi bi-layers" style="color: #F7E8A4;"></i>
              <span>Separate Open &amp; Completed views for presidents</span>
            </div>
            <div class="summary-row">
              <i class="bi bi-key" style="color: #F7E8A4;"></i>
              <span>Secret-key verification for resident signup</span>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- How It Works -->
    <div class="d-flex flex-wrap justify-content-between align-items-end gap-2 mb-3">
      <div>
        <h4 class="fw-bold mb-0" style="color: var(--pf-navy);">How it works</h4>
        <p class="text-muted small mb-0">Three simple steps for residents and block presidents</p>
      </div>
      <div class="d-flex flex-wrap gap-2">
        <span class="status-chip chip-open"><i class="bi bi-clock"></i> OPEN</span>
        <span class="status-chip chip-progress"><i class="bi bi-arrow-repeat"></i> IN_PROGRESS</span>
        <span class="status-chip chip-resolved"><i class="bi bi-check-circle-fill"></i> RESOLVED</span>
      </div>
    </div>

    <div class="row g-3">
      <div class="col-md-4">
        <div class="pf-card card-blue">
          <div class="step-badge step-blue">1</div>
          <h6 class="fw-bold" style="color: var(--pf-navy);">Register your flat</h6>
          <p class="text-muted small mb-0">
            Create an account using your block, floor, flat number, and the community secret key.
          </p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="pf-card card-gold">
          <div class="step-badge step-gold">2</div>
          <h6 class="fw-bold" style="color: var(--pf-navy);">Submit an issue</h6>
          <p class="text-muted small mb-0">
            Pick a category and describe the problem so it goes straight to your block president.
          </p>
        </div>
      </div>
      <div class="col-md-4">
        <div class="pf-card card-emerald">
          <div class="step-badge step-emerald">3</div>
          <h6 class="fw-bold" style="color: var(--pf-navy);">Track updates live</h6>
          <p class="text-muted small mb-0">
            Monitor progress directly on your dashboard as your president updates the ticket status.
          </p>
        </div>
      </div>
    </div>

  </main>

  <!-- Footer -->
  <footer class="py-3">
    <div class="container d-flex flex-wrap justify-content-between align-items-center gap-2 small text-muted"
         style="max-width: 1120px;">
      <span>Gated Community Complaint Tracker</span>
      <span>Built with Spring MVC, Spring Data JPA &amp; MySQL</span>
    </div>
  </footer>

  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>