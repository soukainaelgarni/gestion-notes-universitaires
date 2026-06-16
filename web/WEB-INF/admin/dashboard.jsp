<%-- 
    Document   : dashboard
    Created on : 20 févr. 2026, 16:34:09
    Author     : XPS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Tableau de bord </title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body>
<%@ include file="sidebar.jsp" %>

<div class="main-content">

    <%-- Topbar --%>
    <div class="topbar">
        <h6><i class="fas fa-chart-bar me-2" style="color:#f5a623"></i>Tableau de bord</h6>
        <div class="d-flex gap-2">
            <div class="dropdown">
                <button class="btn btn-sm dropdown-toggle"
                        style="background:#3d3b8e;color:white;border-radius:10px"
                        data-bs-toggle="dropdown">
                    <i class="fas fa-file-csv me-1"></i>Export CSV
                </button>
                <ul class="dropdown-menu">
                    <li><a class="dropdown-item"
                           href="${pageContext.request.contextPath}/admin/export?type=csv&data=etudiants">
                        <i class="fas fa-user-graduate me-2"></i>Étudiants</a></li>
                    <li><a class="dropdown-item"
                           href="${pageContext.request.contextPath}/admin/export?type=csv&data=professeurs">
                        <i class="fas fa-chalkboard-teacher me-2"></i>Professeurs</a></li>
                    <li><a class="dropdown-item"
                           href="${pageContext.request.contextPath}/admin/export?type=csv&data=matieres">
                        <i class="fas fa-book me-2"></i>Matières</a></li>
                </ul>
            </div>
            <div class="dropdown">
                <button class="btn btn-sm dropdown-toggle"
                        style="background:#f5a623;color:white;border-radius:10px"
                        data-bs-toggle="dropdown">
                    <i class="fas fa-file-pdf me-1"></i>Export PDF
                </button>
                <ul class="dropdown-menu">
                    <li><a class="dropdown-item"
                           href="${pageContext.request.contextPath}/admin/export?type=pdf&data=etudiants">
                        <i class="fas fa-user-graduate me-2"></i>Étudiants</a></li>
                    <li><a class="dropdown-item"
                           href="${pageContext.request.contextPath}/admin/export?type=pdf&data=professeurs">
                        <i class="fas fa-chalkboard-teacher me-2"></i>Professeurs</a></li>
                    <li><a class="dropdown-item"
                           href="${pageContext.request.contextPath}/admin/export?type=pdf&data=matieres">
                        <i class="fas fa-book me-2"></i>Matières</a></li>
                </ul>
            </div>
        </div>
    </div>

    <div class="p-4">

        <%-- Cards compteurs --%>
        <div class="row g-4 mb-4">
            <div class="col-md-3">
                <div class="card border-0 shadow-sm rounded-3">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div style="width:55px;height:55px;
                                    background:linear-gradient(135deg,#f5a623,#e09415);
                                    border-radius:14px"
                             class="d-flex align-items-center justify-content-center">
                            <i class="fas fa-chalkboard-teacher fa-lg text-white"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Professeurs</div>
                            <h4 class="mb-0 fw-bold" style="color:#2d2b5b">
                                <c:out value="${nbProfesseurs}"/>
                            </h4>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card border-0 shadow-sm rounded-3">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div style="width:55px;height:55px;
                                    background:linear-gradient(135deg,#2d2b5b,#3d3b8e);
                                    border-radius:14px"
                             class="d-flex align-items-center justify-content-center">
                            <i class="fas fa-user-graduate fa-lg text-white"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Étudiants</div>
                            <h4 class="mb-0 fw-bold" style="color:#2d2b5b">
                                <c:out value="${nbEtudiants}"/>
                            </h4>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card border-0 shadow-sm rounded-3">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div style="width:55px;height:55px;
                                    background:linear-gradient(135deg,#27ae60,#1e8449);
                                    border-radius:14px"
                             class="d-flex align-items-center justify-content-center">
                            <i class="fas fa-book fa-lg text-white"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Matières</div>
                            <h4 class="mb-0 fw-bold" style="color:#2d2b5b">
                                <c:out value="${nbMatieres}"/>
                            </h4>
                        </div>
                    </div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="card border-0 shadow-sm rounded-3">
                    <div class="card-body d-flex align-items-center gap-3">
                        <div style="width:55px;height:55px;
                                    background:linear-gradient(135deg,#e94560,#c62a47);
                                    border-radius:14px"
                             class="d-flex align-items-center justify-content-center">
                            <i class="fas fa-star fa-lg text-white"></i>
                        </div>
                        <div>
                            <div class="text-muted small">Notes saisies</div>
                            <h4 class="mb-0 fw-bold" style="color:#2d2b5b">
                                <c:out value="${nbNotes}"/>
                            </h4>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%-- Donut + Gauges --%>
        <div class="row g-4 mb-4">

            <%-- Donut --%>
            <div class="col-md-4">
                <div class="card border-0 shadow-sm rounded-3 h-100">
                    <div class="card-header bg-white border-0 pt-3">
                        <h6 class="fw-bold mb-0" style="color:#2d2b5b">
                            <i class="fas fa-chart-pie me-2" style="color:#f5a623"></i>
                            Répartition par filière
                        </h6>
                    </div>
                    <div class="card-body d-flex align-items-center justify-content-center">
                        <canvas id="filiereChart" width="220" height="220"></canvas>
                    </div>
                    <div class="card-footer bg-white border-0 pb-3">
                        <div class="d-flex justify-content-around">
                            <div class="text-center">
                                <div class="fw-bold" style="color:#2d2b5b">
                                    <c:out value="${nbS1}"/>
                                </div>
                                <small class="text-muted">M2I S1</small>
                            </div>
                            <div class="text-center">
                                <div class="fw-bold" style="color:#f5a623">
                                    <c:out value="${nbS2}"/>
                                </div>
                                <small class="text-muted">M2I S2</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%-- Gauge S1 --%>
            <div class="col-md-4">
                <div class="card border-0 shadow-sm rounded-3 h-100">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <h6 class="fw-bold mb-0" style="color:#2d2b5b">Filière M2I S1</h6>
                                <small class="text-muted">Taux d'occupation</small>
                            </div>
                            <div style="width:55px;height:55px;
                                        background:linear-gradient(135deg,#2d2b5b,#3d3b8e);
                                        border-radius:50%;display:flex;align-items:center;
                                        justify-content:center;color:white;
                                        font-weight:700;font-size:14px">
                                <c:out value="${nbS1}"/>
                            </div>
                        </div>
                        <div class="progress rounded-pill" style="height:10px;background:#e8eaf6">
                            <div class="progress-bar rounded-pill"
                                 style="width:${(nbS1 * 100) / maxParFiliere}%;
                                        background:linear-gradient(135deg,#2d2b5b,#3d3b8e)">
                            </div>
                        </div>
                        <div class="d-flex justify-content-between mt-2">
                            <small class="text-muted"><c:out value="${nbS1}"/> inscrits</small>
                            <small class="fw-bold" style="color:#2d2b5b">
                                ${(nbS1 * 100) / maxParFiliere}%
                            </small>
                        </div>
                        <div class="row g-2 mt-3">
                            <div class="col-4">
                                <div class="text-center p-2 rounded-3" style="background:#e8eaf6">
                                    <div class="fw-bold" style="color:#2d2b5b">
                                        <c:out value="${nbS1}"/>
                                    </div>
                                    <small class="text-muted">Inscrits</small>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="text-center p-2 rounded-3" style="background:#e8eaf6">
                                    <div class="fw-bold" style="color:#27ae60">
                                        <c:out value="${maxParFiliere - nbS1}"/>
                                    </div>
                                    <small class="text-muted">Libres</small>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="text-center p-2 rounded-3" style="background:#e8eaf6">
                                    <div class="fw-bold" style="color:#f5a623">
                                        <c:out value="${maxParFiliere}"/>
                                    </div>
                                    <small class="text-muted">Capacité</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <%-- Gauge S2 --%>
            <div class="col-md-4">
                <div class="card border-0 shadow-sm rounded-3 h-100">
                    <div class="card-body p-4">
                        <div class="d-flex justify-content-between align-items-center mb-3">
                            <div>
                                <h6 class="fw-bold mb-0" style="color:#2d2b5b">Filière M2I S2</h6>
                                <small class="text-muted">Taux d'occupation</small>
                            </div>
                            <div style="width:55px;height:55px;
                                        background:linear-gradient(135deg,#f5a623,#e09415);
                                        border-radius:50%;display:flex;align-items:center;
                                        justify-content:center;color:white;
                                        font-weight:700;font-size:14px">
                                <c:out value="${nbS2}"/>
                            </div>
                        </div>
                        <div class="progress rounded-pill" style="height:10px;background:#e8eaf6">
                            <div class="progress-bar rounded-pill"
                                 style="width:${(nbS2 * 100) / maxParFiliere}%;
                                        background:linear-gradient(135deg,#f5a623,#e09415)">
                            </div>
                        </div>
                        <div class="d-flex justify-content-between mt-2">
                            <small class="text-muted"><c:out value="${nbS2}"/> inscrits</small>
                            <small class="fw-bold" style="color:#f5a623">
                                ${(nbS2 * 100) / maxParFiliere}%
                            </small>
                        </div>
                        <div class="row g-2 mt-3">
                            <div class="col-4">
                                <div class="text-center p-2 rounded-3" style="background:#e8eaf6">
                                    <div class="fw-bold" style="color:#f5a623">
                                        <c:out value="${nbS2}"/>
                                    </div>
                                    <small class="text-muted">Inscrits</small>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="text-center p-2 rounded-3" style="background:#e8eaf6">
                                    <div class="fw-bold" style="color:#27ae60">
                                        <c:out value="${maxParFiliere - nbS2}"/>
                                    </div>
                                    <small class="text-muted">Libres</small>
                                </div>
                            </div>
                            <div class="col-4">
                                <div class="text-center p-2 rounded-3" style="background:#e8eaf6">
                                    <div class="fw-bold" style="color:#f5a623">
                                        <c:out value="${maxParFiliere}"/>
                                    </div>
                                    <small class="text-muted">Capacité</small>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%-- Activités récentes --%>
        <div class="row g-4">
            <%-- Derniers professeurs --%>
            <div class="col-md-6">
                <div class="card border-0 shadow-sm rounded-3">
                    <div class="card-header bg-white border-0 pt-3
                                d-flex justify-content-between align-items-center">
                        <h6 class="fw-bold mb-0" style="color:#2d2b5b">
                            <i class="fas fa-chalkboard-teacher me-2" style="color:#f5a623"></i>
                            Professeurs récents
                        </h6>
                        <a href="${pageContext.request.contextPath}/admin/professeurs"
                           class="btn btn-sm"
                           style="background:#f5a623;color:white;border-radius:8px">
                            Voir tous
                        </a>
                    </div>
                    <div class="card-body p-0">
                        <table class="table table-hover mb-0">
                            <thead style="background:#e8eaf6">
                                <tr>
                                    <th class="px-4 py-3" style="color:#2d2b5b">Professeur</th>
                                    <th style="color:#2d2b5b">Email</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${derniersProfesseurs}">
                                    <tr>
                                        <td class="px-4">
                                            <div class="d-flex align-items-center gap-2">
                                                <div style="width:32px;height:32px;
                                                            background:linear-gradient(135deg,#f5a623,#e09415);
                                                            border-radius:8px"
                                                     class="d-flex align-items-center justify-content-center
                                                            text-white fw-bold small">
                                                    <c:out value="${fn:substring(p.prenom, 0, 1)}"/>
                                                </div>
                                                <span class="fw-semibold" style="color:#2d2b5b">
                                                    <c:out value="${p.prenom}"/>
                                                    <c:out value="${p.nom}"/>
                                                </span>
                                            </div>
                                        </td>
                                        <td class="text-muted small">
                                            <c:out value="${p.email}"/>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <%-- Derniers étudiants --%>
            <div class="col-md-6">
                <div class="card border-0 shadow-sm rounded-3">
                    <div class="card-header bg-white border-0 pt-3
                                d-flex justify-content-between align-items-center">
                        <h6 class="fw-bold mb-0" style="color:#2d2b5b">
                            <i class="fas fa-user-graduate me-2" style="color:#3d3b8e"></i>
                            Étudiants récents
                        </h6>
                        <a href="${pageContext.request.contextPath}/admin/etudiants"
                           class="btn btn-sm"
                           style="background:#3d3b8e;color:white;border-radius:8px">
                            Voir tous
                        </a>
                    </div>
                    <div class="card-body p-0">
                        <table class="table table-hover mb-0">
                            <thead style="background:#e8eaf6">
                                <tr>
                                    <th class="px-4 py-3" style="color:#2d2b5b">Étudiant</th>
                                    <th style="color:#2d2b5b">Filière</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="e" items="${derniersEtudiants}">
                                    <tr>
                                        <td class="px-4">
                                            <div class="d-flex align-items-center gap-2">
                                                <div style="width:32px;height:32px;
                                                            background:linear-gradient(135deg,#2d2b5b,#3d3b8e);
                                                            border-radius:8px"
                                                     class="d-flex align-items-center justify-content-center
                                                            text-white fw-bold small">
                                                    <c:out value="${fn:substring(e.prenom, 0, 1)}"/>
                                                </div>
                                                <span class="fw-semibold" style="color:#2d2b5b">
                                                    <c:out value="${e.prenom}"/>
                                                    <c:out value="${e.nom}"/>
                                                </span>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="badge"
                                                  style="background:#3d3b8e;border-radius:8px">
                                                <c:out value="${e.filiere}"/>
                                            </span>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    new Chart(document.getElementById('filiereChart'), {
        type: 'doughnut',
        data: {
            labels: ['M2I S1', 'M2I S2'],
            datasets: [{
                data: [${nbS1}, ${nbS2}],
                backgroundColor: ['#2d2b5b', '#f5a623'],
                borderWidth: 0
            }]
        },
        options: {
            plugins: { legend: { position: 'bottom' } },
            cutout: '65%'
        }
    });
</script>
</body>
</html>