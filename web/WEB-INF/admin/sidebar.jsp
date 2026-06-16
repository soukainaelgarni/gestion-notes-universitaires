<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<style>
    * { margin:0; padding:0; box-sizing:border-box; }
    body { background:#e8eaf6; display:flex; font-family:'Segoe UI',sans-serif; }

    .sidebar {
        width:240px;
        min-height:100vh;
        background:linear-gradient(180deg,#2d2b5b 0%,#3d3b8e 100%);
        position:fixed; top:0; left:0; z-index:1000;
        display:flex; flex-direction:column;
        padding:0;
    }

    /* Logo */
    .sidebar-logo {
        padding:25px 20px;
        display:flex; align-items:center; gap:12px;
        border-bottom:1px solid rgba(255,255,255,0.08);
    }
    .sidebar-logo .icon {
        width:42px; height:42px;
        background:#f5a623;
        border-radius:12px;
        display:flex; align-items:center; justify-content:center;
        flex-shrink:0;
    }
    .sidebar-logo .text-top {
        color:white; font-weight:700; font-size:14px; line-height:1.2;
    }
    .sidebar-logo .text-sub {
        color:rgba(255,255,255,0.5); font-size:11px;
    }

    /* Navigation */
    .sidebar-nav {
        padding:20px 12px;
        flex:1;
    }
    .nav-section {
        color:rgba(255,255,255,0.35);
        font-size:10px; font-weight:700;
        letter-spacing:1.5px;
        text-transform:uppercase;
        padding:0 8px;
        margin-bottom:8px; margin-top:20px;
    }
    .nav-section:first-child { margin-top:0; }
    .sidebar-nav a {
        display:flex; align-items:center; gap:12px;
        padding:11px 14px;
        border-radius:12px;
        color:rgba(255,255,255,0.6);
        text-decoration:none;
        font-size:14px;
        transition:all 0.3s;
        margin-bottom:4px;
    }
    .sidebar-nav a i {
        width:20px; text-align:center; font-size:15px;
    }
    .sidebar-nav a:hover {
        background:rgba(255,255,255,0.08);
        color:white;
    }
    .sidebar-nav a.active {
        background:rgba(245,166,35,0.2);
        color:#f5a623;
        font-weight:600;
    }
    .sidebar-nav a.active i { color:#f5a623; }

    /* Profil bas */
    .sidebar-profile {
        padding:16px 20px;
        border-top:1px solid rgba(255,255,255,0.08);
        display:flex; align-items:center; gap:12px;
    }
    .sidebar-profile .avatar {
        width:38px; height:38px;
        background:#f5a623;
        border-radius:10px;
        display:flex; align-items:center; justify-content:center;
        color:white; font-weight:700; font-size:15px;
        flex-shrink:0;
    }
    .sidebar-profile .info .name {
        color:white; font-weight:600; font-size:13px;
    }
    .sidebar-profile .info .role {
        color:rgba(255,255,255,0.45); font-size:11px;
    }
    .sidebar-profile a.logout {
        margin-left:auto;
        color:rgba(255,255,255,0.4);
        font-size:16px; text-decoration:none;
        transition:color 0.3s;
    }
    .sidebar-profile a.logout:hover { color:#f5a623; }

    /* Contenu principal */
    .main-content {
        margin-left:240px;
        flex:1; min-height:100vh;
    }
    .topbar {
        background:white;
        padding:15px 30px;
        display:flex; align-items:center; justify-content:space-between;
        box-shadow:0 2px 10px rgba(45,43,91,0.08);
    }
    .topbar h6 {
        margin:0; color:#2d2b5b;
        font-weight:700; font-size:16px;
    }
</style>

<div class="sidebar">
    <%-- Logo --%>
    <div class="sidebar-logo">
        <div class="icon">
            <i class="fas fa-graduation-cap text-white"></i>
        </div>
        <div>
            <div class="text-top">Espace Admin</div>
            <div class="text-sub">Université Mohammed Premier</div>
        </div>
    </div>

    <%-- Navigation --%>
    <div class="sidebar-nav">
        <div class="nav-section">Principal</div>
        <a href="${pageContext.request.contextPath}/admin/dashboard"
           class="${pageContext.request.servletPath.contains('dashboard') ? 'active' : ''}">
            <i class="fas fa-chart-bar"></i> Tableau de bord
        </a>

        <div class="nav-section">Gestion</div>
        <a href="${pageContext.request.contextPath}/admin/professeurs"
           class="${pageContext.request.servletPath.contains('professeur') ? 'active' : ''}">
            <i class="fas fa-chalkboard-teacher"></i> Professeurs
        </a>
        <a href="${pageContext.request.contextPath}/admin/etudiants"
           class="${pageContext.request.servletPath.contains('etudiant') ? 'active' : ''}">
            <i class="fas fa-user-graduate"></i> Étudiants
        </a>
        <a href="${pageContext.request.contextPath}/admin/matieres"
           class="${pageContext.request.servletPath.contains('matiere') ? 'active' : ''}">
            <i class="fas fa-book"></i> Matières
        </a>
    </div>

    <%-- Profil --%>
    <div class="sidebar-profile">
        <div class="avatar">
            <c:out value="${fn:substring(sessionScope.utilisateur.prenom, 0, 1)}"/>
        </div>
        <div class="info">
            <div class="name">
                <c:out value="${sessionScope.utilisateur.prenom}"/>
                <c:out value="${sessionScope.utilisateur.nom}"/>
            </div>
            <div class="role">Administrateur</div>
        </div>
        <a href="${pageContext.request.contextPath}/logout" class="logout" title="Déconnexion">
            <i class="fas fa-sign-out-alt"></i>
        </a>
    </div>
</div>