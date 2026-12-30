<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>President Dashboard - Gated Community</title>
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
        radial-gradient(circle at 10% 10%, rgba(14, 124, 123, 0.08), transparent 38%),
        radial-gradient(circle at 90% 90%, rgba(212, 175, 55, 0.08), transparent 35%),
        var(--pf-bg);
      font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
      color: #1F2D3D;
    }

    /* Top Peacock Hero Header */
    .dash-header {
      position: relative;
      background: linear-gradient(135deg, var(--pf-navy) 0%, var(--pf-blue) 48%, var(--pf-teal) 100%);
      color: #ffffff;
      border-radius: 18px;
      padding: 1.5rem 2rem;
      overflow: hidden;
      box-shadow: 0 14px 36px rgba(11, 29, 58, 0.14);
      margin-bottom: 1.5rem;
    }

    .dash-header::after {
      content: "";
      position: absolute;
      width: 220px;
      height: 220px;
      border-radius: 50%;
      right: -70px;
      top: -90px;
      background: radial-gradient(circle, rgba(212, 175, 55, 0.28) 0%, rgba(27, 153, 139, 0.18) 50%, transparent 72%);
      border: 1px solid rgba(212, 175, 55, 0.3);
      pointer-events: none;
    }

    .block-pill {
      display: inline-flex;
      align-items: center;
      gap: 6px;
      padding: 4px 12px;
      border-radius: 999px;
      font-size: 0.78rem;
      font-weight: 600;
      letter-spacing: 0.04em;
      text-transform: uppercase;
      background: rgba(255, 255, 255, 0.12);
      border: 1px solid rgba(212, 175, 55, 0.65);
      color: #F7E8A4;
    }

    .btn-logout {
      background: rgba(255, 255, 255, 0.12);
      border: 1px solid rgba(255, 255, 255, 0.35);
      color: #ffffff;
      font-weight: 600;
      border-radius: 10px;
      padding: 0.45rem 1rem;
      transition: background 0.15s ease, border-color 0.15s ease;
    }

    .btn-logout:hover {
      background: rgba(255, 255, 255, 0.22);
      border-color: rgba(212, 175, 55, 0.8);
      color: #ffffff;
    }

    /* KPI Summary Cards */
    .kpi-card {
      background: #ffffff;
      border: 1px solid var(--pf-border);
      border-radius: 16px;
      padding: 1.1rem 1.35rem;
      box-shadow: 0 6px 20px rgba(11, 29, 58, 0.05);
      display: flex;
      align-items: center;
      justify-content: space-between;
    }

    .kpi-label {
      font-size: 0.78rem;
      text-transform: uppercase;
      letter-spacing: 0.06em;
      color: #5A7078;
      font-weight: 700;
    }

    .kpi-value {
      font-size: 1.75rem;
      font-weight: 700;
      color: var(--pf-navy);
      line-height: 1.15;
    }

    .kpi-icon {
      width: 44px;
      height: 44px;
      border-radius: 12px;
      display: inline-flex;
      align-items: center;
      justify-content: center;
      font-size: 1.25rem;
    }

    .kpi-icon-open {
      background: #FAF3DC;
      color: #9A770E;
      border: 1px solid rgba(212, 175, 55, 0.45);
    }

    .kpi-icon-done {
      background: #E6F6F3;
      color: var(--pf-emerald);
      border: 1px solid rgba(27, 153, 139, 0.3);
    }

    /* Section Cards */
    .pf-card {
      background: #ffffff;
      border: 1px solid var(--pf-border);
      border-radius: 18px;
      overflow: hidden;
      box-shadow: 0 10px 28px rgba(11, 29, 58, 0.06);
      margin-bottom: 1.5rem;
    }

    .pf-card-header {
      padding: 1rem 1.35rem;
      background: #F8FBFB;
      border-bottom: 1px solid var(--pf-border);
      display: flex;
      align-items: center;
      justify-content: space-between;
      font-weight: 700;
      color: var(--pf-navy);
    }

    .pf-card-header .accent-dot {
      width: 10px;
      height: 10px;
      border-radius: 50%;
      display: inline-block;
      margin-right: 8px;
    }

    /* Table Styling */
    .table-pf {
      margin-bottom: 0;
      font-size: 0.9rem;
    }

    .table-pf thead th {
      background: #F2F7F7;
      color: var(--pf-navy);
      font-size: 0.76rem;
      text-transform: uppercase;
      letter-spacing: 0.05em;
      font-weight: 700;
      border-bottom: 1px solid var(--pf-border);
      padding: 0.8rem 0.85rem;
      white-space: nowrap;
    }

    .table-pf tbody td {
      padding: 0.85rem;
      vertical-align: middle;
      border-color: #EAF1F2;
    }

    .table-pf tbody tr:hover {
      background: #F8FCFC;
    }

    /* Status Badges */
    .status-badge {
      display: inline-flex;
      align-items: center;
      gap: 5px;
      padding: 0.32rem 0.7rem;
      border-radius: 999px;
      font-size: 0.74rem;
      font-weight: 700;
      letter-spacing: 0.03em;
      white-space: nowrap;
    }

    .status-open {
      background: #FDF4DA;
      color: #8A6A08;
      border: 1px solid #EBD17C;
    }

    .status-progress {
      background: #E7F0FA;
      color: var(--pf-blue);
      border: 1px solid #B5D0EC;
    }

    .status-resolved {
      background: #E4F5F2;
      color: #0E685C;
      border: 1px solid #A4DDD3;
    }

    .btn-peacock {
      background: linear-gradient(135deg, var(--pf-blue) 0%, var(--pf-teal) 100%);
      border: none;
      color: #ffffff;
      font-weight: 600;
      border-radius: 8px;
      padding: 0.3rem 0.75rem;
      font-size: 0.82rem;
      white-space: nowrap;
    }

    .btn-peacock:hover {
      color: #ffffff;
      filter: brightness(1.06);
    }

    .form-select-sm {
      border-color: var(--pf-border);
      font-size: 0.82rem;
      min-width: 132px;
    }

    .form-select-sm:focus {
      border-color: var(--pf-teal);
      box-shadow: 0 0 0 0.2rem rgba(14, 124, 123, 0.16);
    }

    .alert-peacock-error {
      background: #FDF2F2;
      border: 1px solid #F3C4C4;
      color: #8A1F1F;
    }

    .empty-state {
      padding: 2rem 1rem !important;
      color: #6B8188;
      text-align: center;
    }
  </style>
</head>
<body>
<div class="container py-4" style="max-width: 1240px;">

  <!-- Count complaints safely via JSTL -->
  <c:set var="openCount" value="0" />
  <c:forEach var="item" items="${openComplaints}">
    <c:set var="openCount" value="${openCount + 1}" />
  </c:forEach>
  <c:set var="completedCount" value="0" />
  <c:forEach var="item" items="${completedComplaints}">
    <c:set var="completedCount" value="${completedCount + 1}" />
  </c:forEach>

  <!-- Header -->
  <div class="dash-header d-flex flex-wrap justify-content-between align-items-center gap-3">
    <div class="position-relative" style="z-index: 1;">
      <span class="block-pill mb-2">
        <i class="bi bi-feather2"></i> Block ${sessionScope.loggedInUser.block}
      </span>
      <h3 class="fw-bold mb-1">President Dashboard</h3>
      <div class="small" style="color: rgba(255,255,255,0.82);">
        <i class="bi bi-person-badge me-1"></i> ${sessionScope.loggedInUser.name}
      </div>
    </div>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-logout position-relative" style="z-index: 1;">
      <i class="bi bi-box-arrow-right me-1"></i> Logout
    </a>
  </div>

  <!-- Error Alert -->
  <c:if test="${not empty errorMessage}">
    <div class="alert alert-peacock-error d-flex align-items-center gap-2 rounded-3 py-2 px-3 small mb-4" role="alert">
      <i class="bi bi-exclamation-circle-fill"></i>
      <span>${errorMessage}</span>
    </div>
  </c:if>

  <!-- KPI Row -->
  <div class="row g-3 mb-4">
    <div class="col-md-6">
      <div class="kpi-card">
        <div>
          <div class="kpi-label">Open &amp; Pending</div>
          <div class="kpi-value">${openCount}</div>
        </div>
        <span class="kpi-icon kpi-icon-open"><i class="bi bi-hourglass-split"></i></span>
      </div>
    </div>
    <div class="col-md-6">
      <div class="kpi-card">
        <div>
          <div class="kpi-label">Completed</div>
          <div class="kpi-value">${completedCount}</div>
        </div>
        <span class="kpi-icon kpi-icon-done"><i class="bi bi-check2-circle"></i></span>
      </div>
    </div>
  </div>

  <!-- Table 1: Open & Pending Complaints -->
  <div class="pf-card">
    <div class="pf-card-header">
      <span>
        <span class="accent-dot" style="background: var(--pf-gold);"></span>
        Open &amp; Pending Complaints
      </span>
      <span class="badge rounded-pill" style="background: #FDF4DA; color: #8A6A08;">${openCount}</span>
    </div>
    <div class="table-responsive">
      <table class="table table-pf align-middle">
        <thead>
        <tr>
          <th>ID</th>
          <th>Resident</th>
          <th>Phone</th>
          <th>Floor / Flat</th>
          <th>Title</th>
          <th>Description</th>
          <th>Status</th>
          <th>Update Status</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="c" items="${openComplaints}">
          <tr>
            <td class="fw-semibold" style="color: var(--pf-blue);">#${c.id}</td>
            <td class="fw-semibold">${c.resident.name}</td>
            <td class="text-muted">${c.resident.phoneNumber}</td>
            <td>${c.floorNumber} / ${c.flatNumber}</td>
            <td class="fw-semibold">${c.title}</td>
            <td class="text-muted" style="max-width: 240px;">${c.description}</td>
            <td>
              <c:choose>
                <c:when test="${c.status == 'IN_PROGRESS'}">
                  <span class="status-badge status-progress">
                    <i class="bi bi-arrow-repeat"></i> ${c.status}
                  </span>
                </c:when>
                <c:otherwise>
                  <span class="status-badge status-open">
                    <i class="bi bi-clock"></i> ${c.status}
                  </span>
                </c:otherwise>
              </c:choose>
            </td>
            <td>
              <form action="${pageContext.request.contextPath}/complaints/${c.id}/status"
                    method="post" class="d-flex gap-2 align-items-center">
                <select name="status" class="form-select form-select-sm">
                  <option value="OPEN" ${c.status == 'OPEN' ? 'selected' : ''}>OPEN</option>
                  <option value="IN_PROGRESS" ${c.status == 'IN_PROGRESS' ? 'selected' : ''}>IN_PROGRESS</option>
                  <option value="RESOLVED" ${c.status == 'RESOLVED' ? 'selected' : ''}>RESOLVED</option>
                </select>
                <button type="submit" class="btn btn-peacock">Update</button>
              </form>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty openComplaints}">
          <tr>
            <td colspan="8" class="empty-state">
              <i class="bi bi-inbox fs-4 d-block mb-1"></i>
              No open or pending complaints.
            </td>
          </tr>
        </c:if>
        </tbody>
      </table>
    </div>
  </div>

  <!-- Table 2: Completed Complaints -->
  <div class="pf-card">
    <div class="pf-card-header">
      <span>
        <span class="accent-dot" style="background: var(--pf-emerald);"></span>
        Completed Complaints
      </span>
      <span class="badge rounded-pill" style="background: #E4F5F2; color: #0E685C;">${completedCount}</span>
    </div>
    <div class="table-responsive">
      <table class="table table-pf align-middle">
        <thead>
        <tr>
          <th>ID</th>
          <th>Resident</th>
          <th>Floor / Flat</th>
          <th>Title</th>
          <th>Description</th>
          <th>Status</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="c" items="${completedComplaints}">
          <tr>
            <td class="fw-semibold" style="color: var(--pf-teal);">#${c.id}</td>
            <td class="fw-semibold">${c.resident.name}</td>
            <td>${c.floorNumber} / ${c.flatNumber}</td>
            <td class="fw-semibold">${c.title}</td>
            <td class="text-muted" style="max-width: 280px;">${c.description}</td>
            <td>
              <span class="status-badge status-resolved">
                <i class="bi bi-check-circle-fill"></i> ${c.status}
              </span>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty completedComplaints}">
          <tr>
            <td colspan="6" class="empty-state">
              <i class="bi bi-check2-all fs-4 d-block mb-1"></i>
              No completed complaints yet.
            </td>
          </tr>
        </c:if>
        </tbody>
      </table>
    </div>
  </div>

</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>