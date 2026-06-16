<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Notes — Professeur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { margin:0; background:#f5f6fa; display:flex; }
        .sidebar-mini {
            width:70px; min-height:100vh; background:#1a1a2e;
            display:flex; flex-direction:column; align-items:center;
            padding:20px 0; position:fixed; top:0; left:0; z-index:1000;
        }
        .sidebar-mini .logo {
            width:42px; height:42px;
            background:linear-gradient(135deg,#e94560,#c62a47);
            border-radius:12px; display:flex; align-items:center;
            justify-content:center; margin-bottom:25px;
        }
        .sidebar-mini a {
            width:44px; height:44px; border-radius:12px;
            display:flex; align-items:center; justify-content:center;
            color:rgba(255,255,255,0.5); text-decoration:none;
            transition:all 0.3s; font-size:18px; margin-bottom:8px;
        }
        .sidebar-mini a:hover, .sidebar-mini a.active {
            background:rgba(233,69,96,0.2); color:#e94560;
        }
        .sidebar-mini .logout-btn {
            margin-top:auto; width:44px; height:44px; border-radius:12px;
            display:flex; align-items:center; justify-content:center;
            color:rgba(255,255,255,0.4); text-decoration:none;
            font-size:18px; transition:all 0.3s; margin-bottom:10px;
        }
        .sidebar-mini .logout-btn:hover { background:rgba(233,69,96,0.2); color:#e94560; }
        .main-content { margin-left:70px; flex:1; padding:30px; min-height:100vh; }
        .topbar {
            background:white; padding:15px 25px; border-radius:16px;
            box-shadow:0 4px 15px rgba(0,0,0,0.07);
            display:flex; align-items:center; justify-content:space-between;
            margin-bottom:25px;
        }
        .topbar h6 { margin:0; color:#1a1a2e; font-weight:700; font-size:16px; }
    </style>
</head>
<body>

    <%-- Sidebar --%>
    <div class="sidebar-mini">
        <div class="logo">
            <i class="fas fa-graduation-cap text-white"></i>
        </div>
        <a href="${pageContext.request.contextPath}/professeur/dashboard" title="Dashboard">
            <i class="fas fa-home"></i>
        </a>
        <a href="${pageContext.request.contextPath}/professeur/notes"
           class="active" title="Notes">
            <i class="fas fa-star"></i>
        </a>
        <a href="${pageContext.request.contextPath}/logout"
           class="logout-btn mt-auto" title="Déconnexion">
            <i class="fas fa-sign-out-alt"></i>
        </a>
    </div>

    <div class="main-content">
        <%-- Topbar --%>
        <div class="topbar">
            <h6><i class="fas fa-star me-2" style="color:#e94560"></i>Gestion des Notes</h6>
            <a href="${pageContext.request.contextPath}/professeur/notes?action=new"
               class="btn btn-sm" style="background:#e94560;color:white;border-radius:10px">
                <i class="fas fa-plus me-1"></i>Ajouter une note
            </a>
        </div>

        <%-- Table --%>
        <div class="card border-0 shadow-sm rounded-3">
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead style="background:#f8f9fa">
                        <tr>
                            <th class="px-4 py-3">#</th>
                            <th>Étudiant</th>
                            <th>Matière</th>
                            <th>Semestre</th>
                            <th>Note</th>
                            <th class="text-center">Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:choose>
                            <c:when test="${empty notes}">
                                <tr>
                                    <td colspan="6" class="text-center py-5 text-muted">
                                        <i class="fas fa-inbox fa-2x mb-2 d-block"></i>
                                        Aucune note saisie
                                    </td>
                                </tr>
                            </c:when>
                            <c:otherwise>
                                <c:forEach var="n" items="${notes}" varStatus="s">
                                    <tr>
                                        <td class="px-4">${s.index + 1}</td>
                                        <td>
                                            <div class="d-flex align-items-center gap-2">
                                                <div style="width:35px;height:35px;background:linear-gradient(135deg,#667eea,#764ba2);border-radius:50%"
                                                     class="d-flex align-items-center justify-content-center text-white fw-bold">
                                                    <c:out value="${fn:substring(n.etudiant.prenom, 0, 1)}"/>
                                                </div>
                                                <div class="fw-semibold">
                                                    <c:out value="${n.etudiant.prenom}"/>
                                                    <c:out value="${n.etudiant.nom}"/>
                                                </div>
                                            </div>
                                        </td>
                                        <td><c:out value="${n.matiere.libelle}"/></td>
                                        <td>
                                            <span class="badge" style="background:#0f3460">
                                                S<c:out value="${n.matiere.semestre}"/>
                                            </span>
                                        </td>
                                        <td>
                                            <span class="badge rounded-pill"
                                                  style="background:${n.valeur >= 10 ? '#27ae60' : '#e94560'};font-size:13px;padding:6px 12px">
                                                <c:out value="${n.valeur}"/> / 20
                                            </span>
                                        </td>
                                        <td class="text-center">
                                            <a href="${pageContext.request.contextPath}/professeur/notes?action=edit&id=${n.id}"
                                               class="btn btn-sm btn-outline-primary me-1">
                                                <i class="fas fa-edit"></i>
                                            </a>
                                            <form method="post"
                                                  action="${pageContext.request.contextPath}/professeur/notes"
                                                  style="display:inline"
                                                  onsubmit="return confirm('Supprimer cette note ?')">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="id" value="${n.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-danger">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </c:otherwise>
                        </c:choose>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>