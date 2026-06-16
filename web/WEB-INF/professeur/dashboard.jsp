<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Espace Professeur</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body { margin:0; background:#f5f6fa; display:flex; }

        .sidebar-mini {
            width: 70px;
            min-height: 100vh;
            background: #1a1a2e;
            display: flex;
            flex-direction: column;
            align-items: center;
            padding: 20px 0;
            position: fixed;
            top: 0; left: 0;
            z-index: 1000;
        }
        .sidebar-mini .logo {
            width: 42px; height: 42px;
            background: linear-gradient(135deg,#e94560,#c62a47);
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            margin-bottom: 25px;
        }
        .sidebar-mini a {
            width: 44px; height: 44px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            color: rgba(255,255,255,0.5);
            text-decoration: none;
            transition: all 0.3s;
            font-size: 18px;
            margin-bottom: 8px;
        }
        .sidebar-mini a:hover, .sidebar-mini a.active {
            background: rgba(233,69,96,0.2);
            color: #e94560;
        }
        .sidebar-mini .logout-btn {
            margin-top: auto;
            width: 44px; height: 44px;
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            color: rgba(255,255,255,0.4);
            text-decoration: none;
            font-size: 18px;
            transition: all 0.3s;
            margin-bottom: 10px;
        }
        .sidebar-mini .logout-btn:hover { 
            background: rgba(233,69,96,0.2);
            color: #e94560; 
        }

        .main-content { margin-left: 70px; flex:1; padding:30px; min-height:100vh; }

        /* Welcome card */
        .welcome-card {
            background: linear-gradient(135deg, #4e54c8, #8f94fb);
            border-radius: 20px;
            padding: 30px 35px;
            color: white;
            margin-bottom: 25px;
            position: relative;
            overflow: hidden;
        }
        .welcome-card::before {
            content: '';
            position: absolute;
            right: -30px; top: -30px;
            width: 200px; height: 200px;
            background: rgba(255,255,255,0.08);
            border-radius: 50%;
        }
        .welcome-card::after {
            content: '';
            position: absolute;
            right: 60px; bottom: -50px;
            width: 150px; height: 150px;
            background: rgba(255,255,255,0.06);
            border-radius: 50%;
        }
        .welcome-card h4 { font-weight:700; font-size:24px; margin-bottom:5px; }
        .welcome-card p  { opacity:0.85; margin:0; font-size:14px; }

        /* Stat cards */
        .stat-card {
            border-radius: 16px;
            padding: 22px;
            color: white;
            border: none;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
            transition: transform 0.3s;
            height: 100%;
        }
        .stat-card:hover { transform: translateY(-4px); }
        .card-violet { background: linear-gradient(135deg,#667eea,#764ba2); }
        .card-green  { background: linear-gradient(135deg,#11998e,#38ef7d); }
        .card-orange { background: linear-gradient(135deg,#f093fb,#f5576c); }
        .card-blue   { background: linear-gradient(135deg,#4facfe,#00f2fe); }

        .stat-card .stat-icon {
            width: 45px; height: 45px;
            background: rgba(255,255,255,0.2);
            border-radius: 12px;
            display: flex; align-items: center; justify-content: center;
            font-size: 20px;
            margin-bottom: 15px;
        }
        .stat-card .stat-number { font-size: 32px; font-weight: 700; margin-bottom: 4px; }
        .stat-card .stat-label  { font-size: 13px; opacity: 0.85; }

        /* Action cards */
        .action-card {
            border-radius: 16px;
            border: none;
            box-shadow: 0 4px 15px rgba(0,0,0,0.07);
            transition: transform 0.3s, box-shadow 0.3s;
            text-decoration: none;
            display: block;
            padding: 25px;
            background: white;
        }
        .action-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 10px 25px rgba(0,0,0,0.12);
        }
        .action-card .action-icon {
            width: 50px; height: 50px;
            border-radius: 14px;
            display: flex; align-items: center; justify-content: center;
            font-size: 22px;
            margin-bottom: 12px;
        }
        .action-card h6 { color: #1a1a2e; font-weight: 600; margin-bottom: 4px; }
        .action-card p  { color: #888; font-size: 13px; margin: 0; }

        .section-title {
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 18px;
            font-size: 16px;
        }
    </style>
</head>
<body>

    <%-- Sidebar mini --%>
    <div class="sidebar-mini">
        <div class="logo">
            <i class="fas fa-graduation-cap text-white"></i>
        </div>

        <a href="${pageContext.request.contextPath}/professeur/dashboard"
           class="active" title="Dashboard">
            <i class="fas fa-home"></i>
        </a>
        <a href="${pageContext.request.contextPath}/professeur/notes"
           title="Notes">
            <i class="fas fa-star"></i>
        </a>

        <a href="${pageContext.request.contextPath}/logout"
           class="logout-btn mt-auto" title="Déconnexion">
            <i class="fas fa-sign-out-alt"></i>
        </a>
    </div>

    <%-- Contenu principal --%>
    <div class="main-content">

        <%-- Welcome card --%>
        <div class="welcome-card mb-4">
            <div style="position:relative;z-index:1">
                <p class="mb-1" style="opacity:0.8;font-size:14px">
                    <i class="fas fa-hand-wave me-1"></i> Bonjour,
                </p>
                <h4>
                    Mr.(Mme) <c:out value="${sessionScope.utilisateur.prenom}"/>
                    <c:out value="${sessionScope.utilisateur.nom}"/>
                </h4>
                <p>Bienvenue dans votre espace professeur — Université Mohammed Premier</p>
            </div>
        </div>

        <%-- Stats --%>
        <p class="section-title">Vue d'ensemble</p>
        <div class="row g-4 mb-4">
            <div class="col-md-3 col-6">
                <div class="stat-card card-violet">
                    <div class="stat-icon"><i class="fas fa-star"></i></div>
                    <div class="stat-number"><c:out value="${nbNotes}"/></div>
                    <div class="stat-label">Notes saisies</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card card-green">
                    <div class="stat-icon"><i class="fas fa-book"></i></div>
                    <div class="stat-number"><c:out value="${nbMatieres}"/></div>
                    <div class="stat-label">Matières</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card card-orange">
                    <div class="stat-icon"><i class="fas fa-user-graduate"></i></div>
                    <div class="stat-number"><c:out value="${nbEtudiants}"/></div>
                    <div class="stat-label">Étudiants</div>
                </div>
            </div>
            <div class="col-md-3 col-6">
                <div class="stat-card card-blue">
                    <div class="stat-icon"><i class="fas fa-calendar-check"></i></div>
                    <div class="stat-number">S1/S2</div>
                    <div class="stat-label">Semestres</div>
                </div>
            </div>
        </div>

        <%-- Accès rapides --%>
        <p class="section-title">Accès rapides</p>
        <div class="row g-4">
            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/professeur/notes?action=new"
                   class="action-card">
                    <div class="action-icon" style="background:rgba(233,69,96,0.1)">
                        <i class="fas fa-plus" style="color:#e94560"></i>
                    </div>
                    <h6>Ajouter une note</h6>
                    <p>Saisir une nouvelle note pour un étudiant</p>
                </a>
            </div>
            <div class="col-md-4">
                <a href="${pageContext.request.contextPath}/professeur/notes"
                   class="action-card">
                    <div class="action-icon" style="background:rgba(102,126,234,0.1)">
                        <i class="fas fa-list" style="color:#667eea"></i>
                    </div>
                    <h6>Liste des notes</h6>
                    <p>Consulter et modifier les notes saisies</p>
                </a>
            </div>
           
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>