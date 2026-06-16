<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Bulletin de Notes</title>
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
            background:linear-gradient(135deg,#4facfe,#00f2fe);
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
            background:rgba(79,172,254,0.2); color:#4facfe;
        }
        .sidebar-mini .logout-btn {
            margin-top:auto; width:44px; height:44px; border-radius:12px;
            display:flex; align-items:center; justify-content:center;
            color:rgba(255,255,255,0.4); text-decoration:none;
            font-size:18px; transition:all 0.3s; margin-bottom:10px;
        }
        .sidebar-mini .logout-btn:hover { background:rgba(79,172,254,0.2); color:#4facfe; }
        .main-content { margin-left:70px; flex:1; padding:30px; min-height:100vh; }

        /* Bulletin styles */
        .bulletin-header {
            background:white; border-radius:16px;
            padding:25px 30px; margin-bottom:25px;
            box-shadow:0 4px 15px rgba(0,0,0,0.07);
        }
        .univ-name {
            font-weight:700; color:#1a1a2e; font-size:16px;
        }
        .univ-sub {
            color:#888; font-size:13px;
        }
        .etudiant-info {
            background:linear-gradient(135deg,#4facfe,#00f2fe);
            border-radius:12px; padding:15px 20px; color:white;
            margin-top:15px;
        }
        .topbar {
            background:white; padding:15px 25px; border-radius:16px;
            box-shadow:0 4px 15px rgba(0,0,0,0.07);
            display:flex; align-items:center; justify-content:space-between;
            margin-bottom:25px;
        }
        .topbar h6 { margin:0; color:#1a1a2e; font-weight:700; font-size:16px; }
        .mention-badge {
            font-size:15px; font-weight:700; padding:8px 20px;
            border-radius:20px;
        }
    </style>
</head>
<body>

    <%-- Sidebar --%>
  <div class="sidebar-mini">
    <div class="logo">
        <i class="fas fa-graduation-cap text-white"></i>
    </div>
    <a href="${pageContext.request.contextPath}/etudiant/dashboard"
       class="active" title="Dashboard">
        <i class="fas fa-home"></i>
    </a>
    <a href="${pageContext.request.contextPath}/etudiant/bulletin"
       title="Mon Bulletin">
        <i class="fas fa-file-alt"></i>
    </a>
    <a href="${pageContext.request.contextPath}/logout"
       class="logout-btn mt-auto" title="Déconnexion">
        <i class="fas fa-sign-out-alt"></i>
    </a>
</div>

    <div class="main-content">

        <%-- Topbar --%>
        <div class="topbar">
            <h6>
                <i class="fas fa-file-alt me-2" style="color:#4facfe"></i>
                Mon Bulletin de Notes
            </h6>
            <a href="${pageContext.request.contextPath}/etudiant/bulletin.pdf"
               class="btn btn-sm" style="background:#11998e;color:white;border-radius:10px">
                <i class="fas fa-download me-1"></i>Télécharger PDF
            </a>
        </div>

        <%-- En-tête bulletin --%>
        <div class="bulletin-header">
            <div class="d-flex justify-content-between align-items-start">
                <div>
                    <div class="univ-name">
                        <i class="fas fa-university me-2" style="color:#4facfe"></i>
                        Université Mohammed Premier
                    </div>
                    <div class="univ-sub">Faculté des Sciences — Oujda</div>
                    <div class="univ-sub mt-1">Année universitaire 2025 / 2026</div>
                </div>
                
            </div>

            <%-- Infos étudiant --%>
            <div class="etudiant-info mt-3">
                <div class="row">
                    <div class="col-md-3">
                        <div style="opacity:0.8;font-size:12px">Nom & Prénom</div>
                        <div class="fw-bold">
                            <c:out value="${sessionScope.utilisateur.prenom}"/>
                            <c:out value="${sessionScope.utilisateur.nom}"/>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div style="opacity:0.8;font-size:12px">CNE</div>
                        <div class="fw-bold">
                            <c:out value="${sessionScope.utilisateur.cne}"/>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div style="opacity:0.8;font-size:12px">CNI</div>
                        <div class="fw-bold">
                            <c:out value="${sessionScope.utilisateur.cni}"/>
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div style="opacity:0.8;font-size:12px">Email</div>
                        <div class="fw-bold">
                            <c:out value="${sessionScope.utilisateur.email}"/>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%-- Notes Semestre 1 --%>
        <div class="card border-0 shadow-sm rounded-3 mb-4">
            <div class="card-header bg-white border-0 pt-3 pb-0">
                <h6 class="fw-bold mb-0">
                    <span class="badge me-2" style="background:#0f3460">S1</span>
                    Semestre 1
                </h6>
            </div>
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead style="background:#f8f9fa">
                        <tr>
                            <th class="px-4 py-3">Matière</th>
                            <th>Professeur</th>
                            <th>Note / 20</th>
                            <th>Résultat</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="hasS1" value="false"/>
                        <c:forEach var="n" items="${notes}">
                            <c:if test="${n.matiere.semestre == 1}">
                                <c:set var="hasS1" value="true"/>
                                <tr>
                                    <td class="px-4 fw-semibold">
                                        <c:out value="${n.matiere.libelle}"/>
                                    </td>
                                    <td class="text-muted">
                                        <c:out value="${n.matiere.professeur.prenom}"/>
                                        <c:out value="${n.matiere.professeur.nom}"/>
                                    </td>
                                    <td>
                                        <span class="badge rounded-pill"
                                              style="background:${n.valeur >= 10 ? '#27ae60' : '#e94560'};font-size:13px;padding:6px 12px">
                                            <c:out value="${n.valeur}"/>
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${n.valeur >= 10}">
                                                <span class="text-success fw-semibold">
                                                    <i class="fas fa-check-circle me-1"></i>Validé
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-danger fw-semibold">
                                                    <i class="fas fa-times-circle me-1"></i>Non validé
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                        <c:if test="${hasS1 == 'false'}">
                            <tr>
                                <td colspan="4" class="text-center py-3 text-muted">
                                    Aucune note pour ce semestre
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <%-- Notes Semestre 2 --%>
        <div class="card border-0 shadow-sm rounded-3 mb-4">
            <div class="card-header bg-white border-0 pt-3 pb-0">
                <h6 class="fw-bold mb-0">
                    <span class="badge me-2" style="background:#e94560">S2</span>
                    Semestre 2
                </h6>
            </div>
            <div class="card-body p-0">
                <table class="table table-hover mb-0">
                    <thead style="background:#f8f9fa">
                        <tr>
                            <th class="px-4 py-3">Matière</th>
                            <th>Professeur</th>
                            <th>Note / 20</th>
                            <th>Résultat</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:set var="hasS2" value="false"/>
                        <c:forEach var="n" items="${notes}">
                            <c:if test="${n.matiere.semestre == 2}">
                                <c:set var="hasS2" value="true"/>
                                <tr>
                                    <td class="px-4 fw-semibold">
                                        <c:out value="${n.matiere.libelle}"/>
                                    </td>
                                    <td class="text-muted">
                                        <c:out value="${n.matiere.professeur.prenom}"/>
                                        <c:out value="${n.matiere.professeur.nom}"/>
                                    </td>
                                    <td>
                                        <span class="badge rounded-pill"
                                              style="background:${n.valeur >= 10 ? '#27ae60' : '#e94560'};font-size:13px;padding:6px 12px">
                                            <c:out value="${n.valeur}"/>
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${n.valeur >= 10}">
                                                <span class="text-success fw-semibold">
                                                    <i class="fas fa-check-circle me-1"></i>Validé
                                                </span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-danger fw-semibold">
                                                    <i class="fas fa-times-circle me-1"></i>Non validé
                                                </span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:if>
                        </c:forEach>
                        <c:if test="${hasS2 == 'false'}">
                            <tr>
                                <td colspan="4" class="text-center py-3 text-muted">
                                    Aucune note pour ce semestre
                                </td>
                            </tr>
                        </c:if>
                    </tbody>
                </table>
            </div>
        </div>

        <%-- Moyenne générale + Mention --%>
        
        
        <div class="card border-0 shadow-sm rounded-3">
            <div class="card-body p-4">
                <div class="d-flex align-items-center justify-content-between">
                    <div>
                        <div class="text-muted small mb-1">Moyenne Générale</div>
                        <h3 class="fw-bold mb-0" style="color:#1a1a2e">
                            
                            
                            
                           <c:choose>
    <c:when test="${notesCompletes}">
        <%-- Moyenne visible --%>
        <div class="moyenne-card">
            <div>
                <div class="label">Moyenne générale</div>
                <div class="value">
                    <c:out value="${moyenne}"/> / 20
                </div>
            </div>
            <i class="fas fa-chart-line fa-3x" style="opacity:0.3"></i>
        </div>
    </c:when>
    <c:otherwise>
        <%-- Notes incomplètes --%>
        <div class="alert border-0 rounded-3 d-flex align-items-center gap-3 mb-4"
             style="background:linear-gradient(135deg,#fff3cd,#ffeaa7)">
            <i class="fas fa-clock fa-2x" style="color:#f39c12"></i>
            <div>
                <div class="fw-bold" style="color:#856404">Moyenne non disponible</div>
                <div class="small" style="color:#856404">
                    La moyenne sera calculée une fois toutes les notes saisies.
                </div>
            </div>
        </div>
    </c:otherwise>
</c:choose>  
                                       
                                
                        </h3>
                    </div>
                    
                
                    <c:if test="${not empty moyenne}">
                        <c:choose>
                            <c:when test="${moyenne >= 16}">
                                <span class="mention-badge" style="background:#d4edda;color:#155724">
                                    🏆 Très Bien
                                </span>
                            </c:when>
                            <c:when test="${moyenne >= 14}">
                                <span class="mention-badge" style="background:#cce5ff;color:#004085">
                                     Bien
                                </span>
                            </c:when>
                            <c:when test="${moyenne >= 12}">
                                <span class="mention-badge" style="background:#fff3cd;color:#856404">
                                     Assez Bien
                                </span>
                            </c:when>
                            <c:when test="${moyenne >= 10}">
                                <span class="mention-badge" style="background:#e2e3e5;color:#383d41">
                                     Passable
                                </span>
                            </c:when>
                            <c:otherwise>
                                <span class="mention-badge" style="background:#f8d7da;color:#721c24">
                                     Insuffisant
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </c:if>
                </div>
            </div>
        </div>

    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>