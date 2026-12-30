<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Resident Dashboard - Gated Community</title>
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

    .form-label {
      color: var(--pf-navy);
      font-weight: 600;
      font-size: 0.84rem;
      margin-bottom: 0.35rem;
    }

    .form-control,
    .form-select {
      border-color: var(--pf-border);
      font-size: 0.9rem;
    }

    .form-control:focus,
    .form-select:focus {
      border-color: var(--pf-teal);
      box-shadow: 0 0 0 0.2rem rgba(14, 124, 123, 0.16);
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
      padding: 0.48rem 1.15rem;
      font-size: 0.88rem;
      white-space: nowrap;
    }

    .btn-peacock:hover {
      color: #ffffff;
      filter: brightness(1.06);
    }

    .btn-peacock-sm {
      background: linear-gradient(135deg, var(--pf-blue) 0%, var(--pf-teal) 100%);
      border: none;
      color: #ffffff;
      font-weight: 600;
      border-radius: 8px;
      padding: 0.28rem 0.7rem;
      font-size: 0.8rem;
      white-space: nowrap;
    }

    .btn-peacock-sm:hover {
      color: #ffffff;
      filter: brightness(1.06);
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
  <c:set var="activeCount" value="0" />
  <c:set var="resolvedCount" value="0" />
  <c:forEach var="item" items="${complaints}">
    <c:choose>
      <c:when test="${item.status == 'RESOLVED'}">
        <c:set var="resolvedCount" value="${resolvedCount + 1}" />
      </c:when>
      <c:otherwise>
        <c:set var="activeCount" value="${activeCount + 1}" />
      </c:otherwise>
    </c:choose>
  </c:forEach>

  <!-- Header -->
  <div class="dash-header d-flex flex-wrap justify-content-between align-items-center gap-3">
    <div class="position-relative" style="z-index: 1;">
      <span class="block-pill mb-2">
        <i class="bi bi-feather2"></i> Block ${sessionScope.loggedInUser.block}
      </span>
      <h3 class="fw-bold mb-1">Resident Complaint Dashboard</h3>
      <div class="small" style="color: rgba(255,255,255,0.82);">
        <i class="bi bi-person-circle me-1"></i> ${sessionScope.loggedInUser.name}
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
          <div class="kpi-label">Active Complaints</div>
          <div class="kpi-value">${activeCount}</div>
        </div>
        <span class="kpi-icon kpi-icon-open"><i class="bi bi-hourglass-split"></i></span>
      </div>
    </div>
    <div class="col-md-6">
      <div class="kpi-card">
        <div>
          <div class="kpi-label">Resolved</div>
          <div class="kpi-value">${resolvedCount}</div>
        </div>
        <span class="kpi-icon kpi-icon-done"><i class="bi bi-check2-circle"></i></span>
      </div>
    </div>
  </div>

  <!-- Raise New Complaint -->
  <div class="pf-card">
    <div class="pf-card-header">
      <span>
        <span class="accent-dot" style="background: var(--pf-blue);"></span>
        Raise a Complaint
      </span>
    </div>
    <div class="p-4">
      <form action="${pageContext.request.contextPath}/complaints" method="post" class="row g-3">
        <div class="col-md-6">
          <label class="form-label">Title</label>
          <input type="text" name="title" class="form-control" placeholder="Short summary of the issue" required>
        </div>
        <div class="col-md-6">
          <label class="form-label">Category</label>
          <select name="category" class="form-select" required>
            <option value="Plumbing">Plumbing</option>
            <option value="Electrical">Electrical</option>
            <option value="Security">Security</option>
            <option value="Cleanliness">Cleanliness</option>
          </select>
        </div>
        <div class="col-md-3">
          <label class="form-label">Floor Number</label>
          <input type="number" name="floorNumber" class="form-control"
                 value="${sessionScope.loggedInUser.floorNumber}">
        </div>
        <div class="col-md-3">
          <label class="form-label">Flat Number</label>
          <input type="text" name="flatNumber" class="form-control"
                 value="${sessionScope.loggedInUser.flatNumber}">
        </div>
        <div class="col-md-6">
          <label class="form-label">Description</label>
          <textarea name="description" rows="2" class="form-control" placeholder="Describe the issue clearly..." required></textarea>
        </div>
        <div class="col-12">
          <button type="submit" class="btn btn-peacock">
            <i class="bi bi-send me-1"></i> Submit Complaint
          </button>
        </div>
      </form>
    </div>
  </div>

  <!-- My Complaints -->
  <div class="pf-card">
    <div class="pf-card-header">
      <span>
        <span class="accent-dot" style="background: var(--pf-gold);"></span>
        My Complaints
      </span>
      <span class="badge rounded-pill" style="background: #E7F0FA; color: var(--pf-blue);">${activeCount + resolvedCount}</span>
    </div>
    <div class="table-responsive">
      <table class="table table-pf align-middle">
        <thead>
        <tr>
          <th>ID</th>
          <th>Title</th>
          <th>Category</th>
          <th>Floor / Flat</th>
          <th>Description</th>
          <th>Status</th>
          <th style="width: 170px;">Actions</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="c" items="${complaints}">
          <tr>
            <td class="fw-semibold" style="color: var(--pf-blue);">#${c.id}</td>
            <td class="fw-semibold">${c.title}</td>
            <td>${c.category}</td>
            <td>${c.floorNumber} / ${c.flatNumber}</td>
            <td class="text-muted" style="max-width: 280px;">${c.description}</td>
            <td>
              <c:choose>
                <c:when test="${c.status == 'RESOLVED'}">
                  <span class="status-badge status-resolved">
                    <i class="bi bi-check-circle-fill"></i> ${c.status}
                  </span>
                </c:when>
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
              <div class="d-flex gap-2 align-items-center">
                <c:choose>
                  <c:when test="${c.status == 'RESOLVED'}">
                    <span class="text-muted small">Locked</span>
                  </c:when>
                  <c:otherwise>
                    <button type="button"
                            class="btn btn-peacock-sm edit-complaint-btn"
                            data-id="${c.id}"
                            data-floor="${c.floorNumber}"
                            data-flat="${c.flatNumber}"
                            data-description="<c:out value='${c.description}' />">
                      <i class="bi bi-pencil me-1"></i>Edit
                    </button>
                    <form action="${pageContext.request.contextPath}/complaints/${c.id}/cancel"
                          method="post" class="d-inline m-0">
                      <button type="submit" class="btn btn-sm btn-outline-danger rounded-2 py-1 px-2">
                        Cancel
                      </button>
                    </form>
                  </c:otherwise>
                </c:choose>
              </div>
            </td>
          </tr>
        </c:forEach>
        <c:if test="${empty complaints}">
          <tr>
            <td colspan="7" class="empty-state">
              <i class="bi bi-inbox fs-4 d-block mb-1"></i>
              No complaints raised yet.
            </td>
          </tr>
        </c:if>
        </tbody>
      </table>
    </div>
  </div>

</div>

<!-- Edit Complaint Modal -->
<div class="modal fade" id="editComplaintModal" tabindex="-1" aria-hidden="true">
  <div class="modal-dialog modal-dialog-centered">
    <div class="modal-content border-0 shadow" style="border-radius: 16px; overflow: hidden;">
      <div class="modal-header text-white"
           style="background: linear-gradient(135deg, var(--pf-navy) 0%, var(--pf-blue) 60%, var(--pf-teal) 100%);">
        <h5 class="modal-title fw-semibold">
          Edit Complaint <span id="editModalId" class="badge bg-light text-dark ms-1"></span>
        </h5>
        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <form id="editComplaintForm" method="post">
        <div class="modal-body p-4">
          <div class="row g-3 mb-3">
            <div class="col-6">
              <label for="editFloorNumber" class="form-label">Floor Number</label>
              <input type="number" id="editFloorNumber" name="floorNumber" class="form-control" required>
            </div>
            <div class="col-6">
              <label for="editFlatNumber" class="form-label">Flat Number</label>
              <input type="text" id="editFlatNumber" name="flatNumber" class="form-control" required>
            </div>
          </div>
          <div class="mb-0">
            <label for="editDescription" class="form-label">Description</label>
            <textarea id="editDescription" name="description" rows="3" class="form-control" required></textarea>
          </div>
        </div>
        <div class="modal-footer bg-light border-0 px-4 py-3">
          <button type="button" class="btn btn-outline-secondary rounded-2" data-bs-dismiss="modal">Close</button>
          <button type="submit" class="btn btn-peacock">Save Changes</button>
        </div>
      </form>
    </div>
  </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
  document.addEventListener('DOMContentLoaded', function () {
    const contextPath = '${pageContext.request.contextPath}';
    const modalEl = document.getElementById('editComplaintModal');
    const editModal = new bootstrap.Modal(modalEl);
    const form = document.getElementById('editComplaintForm');
    const idBadge = document.getElementById('editModalId');
    const floorInput = document.getElementById('editFloorNumber');
    const flatInput = document.getElementById('editFlatNumber');
    const descInput = document.getElementById('editDescription');

    document.querySelectorAll('.edit-complaint-btn').forEach(function (btn) {
      btn.addEventListener('click', function () {
        const id = btn.getAttribute('data-id');
        idBadge.textContent = '#' + id;
        form.action = contextPath + '/complaints/' + id + '/edit';
        floorInput.value = btn.getAttribute('data-floor') || '';
        flatInput.value = btn.getAttribute('data-flat') || '';
        descInput.value = btn.getAttribute('data-description') || '';
        editModal.show();
      });
    });
  });
</script>
</body>
</html>