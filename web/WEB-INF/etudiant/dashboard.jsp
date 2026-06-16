<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Dashboard Étudiant</title>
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

        .welcome-card {
            background:linear-gradient(135deg,#4facfe,#00f2fe);
            border-radius:20px; padding:30px 35px; color:white;
            margin-bottom:25px; position:relative; overflow:hidden;
        }
        .welcome-card::before {
            content:''; position:absolute; right:-30px; top:-30px;
            width:200px; height:200px; background:rgba(255,255,255,0.08);
            border-radius:50%;
        }
        .welcome-card::after {
            content:''; position:absolute; right:60px; bottom:-50px;
            width:150px; height:150px; background:rgba(255,255,255,0.06);
            border-radius:50%;
        }
        .welcome-card h4 { font-weight:700; font-size:24px; margin-bottom:5px; }
        .welcome-card p  { opacity:0.85; margin:0; font-size:14px; }

        .stat-card {
            border-radius:16px; padding:22px; color:white;
            border:none; box-shadow:0 8px 20px rgba(0,0,0,0.1);
            transition:transform 0.3s; height:100%;
        }
        .stat-card:hover { transform:translateY(-4px); }
        .card-violet { background:linear-gradient(135deg,#667eea,#764ba2); }
        .card-green  { background:linear-gradient(135deg,#11998e,#38ef7d); }
        .card-orange { background:linear-gradient(135deg,#f093fb,#f5576c); }

        .stat-card .stat-icon {
            width:45px; height:45px; background:rgba(255,255,255,0.2);
            border-radius:12px; display:flex; align-items:center;
            justify-content:center; font-size:20px; margin-bottom:15px;
        }
        .stat-card .stat-number { font-size:32px; font-weight:700; margin-bottom:4px; }
        .stat-card .stat-label  { font-size:13px; opacity:0.85; }

        .action-card {
            border-radius:16px; border:none;
            box-shadow:0 4px 15px rgba(0,0,0,0.07);
            transition:transform 0.3s, box-shadow 0.3s;
            text-decoration:none; display:block;
            padding:25px; background:white;
        }
        .action-card:hover {
            transform:translateY(-4px);
            box-shadow:0 10px 25px rgba(0,0,0,0.12);
        }
        .action-card .action-icon {
            width:50px; height:50px; border-radius:14px;
            display:flex; align-items:center; justify-content:center;
            font-size:22px; margin-bottom:12px;
        }
        .action-card h6 { color:#1a1a2e; font-weight:600; margin-bottom:4px; }
        .action-card p  { color:#888; font-size:13px; margin:0; }
        .section-title { font-weight:700; color:#1a1a2e; margin-bottom:18px; font-size:16px; }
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

        <%-- Welcome card --%>
        <div class="welcome-card mb-4">
            <div style="position:relative;z-index:1">
                <p class="mb-1" style="opacity:0.8;font-size:14px">
                    <i class="fas fa-hand-wave me-1"></i> Bonjour,
                </p>
                <h4>
                    <c:out value="${sessionScope.utilisateur.prenom}"/>
                    <c:out value="${sessionScope.utilisateur.nom}"/>
                </h4>
                <p>
                   
                    Etudiant(e)
                    — Université Mohammed Premier
                </p>
            </div>
        </div>

        <%-- Stats --%>
        <p class="section-title">Mon parcours</p>
        <div class="row g-4 mb-4">
            <div class="col-md-4 col-6">
                <div class="stat-card card-violet">
                    <div class="stat-icon"><i class="fas fa-star"></i></div>
                    <div class="stat-number"><c:out value="${nbNotes}"/></div>
                    <div class="stat-label">Notes Entrées</div>
                </div>
            </div>
            <div class="col-md-4 col-6">
                <div class="stat-card card-green">
                    <div class="stat-icon"><i class="fas fa-chart-line"></i></div>
                    <div class="stat-number">
                        <c:choose>
                            <c:when test="${not empty moyenne}">
                                <c:out value="${moyenne}"/>
                            </c:when>
                            <c:otherwise>—</c:otherwise>
                        </c:choose>
                    </div>
                    <div class="stat-label">Moyenne générale</div>
                </div>
            </div>
            <div class="col-md-4 col-6">
                <div class="stat-card card-orange">
                    <div class="stat-icon"><i class="fas fa-book"></i></div>
                    <div class="stat-number"><c:out value="${nbMatieres}"/></div>
                    <div class="stat-label">Matières</div>
                </div>
            </div>
        </div>

        <%-- Accès rapides --%>
        <p class="section-title">Accès rapides</p>
        <div class="row g-4">
    
            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/etudiant/bulletin"
                   class="action-card">
                    <div class="action-icon" style="background:rgba(102,126,234,0.1)">
                        <i class="fas fa-file-alt" style="color:#667eea"></i>
                    </div>
                    <h6>Mon Bulletin</h6>
                    <p>Voir mon bulletin de notes complet</p>
                </a>
            </div>
          
        </div>

    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>