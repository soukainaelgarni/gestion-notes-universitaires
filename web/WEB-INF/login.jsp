<%-- 
    Document   : login
    Created on : 20 févr. 2026, 16:28:25
    Author     : XPS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion — GestionNotes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        * { margin:0; padding:0; box-sizing:border-box; }
        body {
            min-height:100vh;
            background:#e8eaf6;
            display:flex;
            align-items:center;
            justify-content:center;
            font-family:'Segoe UI', sans-serif;
        }
        .login-wrapper {
            display:flex;
            width:900px;
            min-height:520px;
            border-radius:24px;
            overflow:hidden;
            box-shadow:0 20px 60px rgba(45,43,91,0.2);
        }
        /* Panneau gauche */
        .login-left {
            width:45%;
            background:linear-gradient(160deg, #2d2b5b 0%, #3d3b8e 100%);
            padding:50px 40px;
            display:flex;
            flex-direction:column;
            justify-content:center;
            position:relative;
            overflow:hidden;
        }
        .login-left::before {
            content:'';
            position:absolute;
            top:-60px; right:-60px;
            width:220px; height:220px;
            background:rgba(245,166,35,0.15);
            border-radius:50%;
        }
        .login-left::after {
            content:'';
            position:absolute;
            bottom:-40px; left:-40px;
            width:160px; height:160px;
            background:rgba(255,255,255,0.06);
            border-radius:50%;
        }
        .login-left .logo {
            width:56px; height:56px;
            background:#f5a623;
            border-radius:16px;
            display:flex; align-items:center; justify-content:center;
            margin-bottom:30px;
            position:relative; z-index:1;
        }
        .login-left h2 {
            color:white; font-weight:700;
            font-size:26px; margin-bottom:12px;
            position:relative; z-index:1;
        }
        .login-left p {
            color:rgba(255,255,255,0.65);
            font-size:14px; line-height:1.7;
            position:relative; z-index:1;
        }
        .login-left .badge-info {
            margin-top:40px;
            background:rgba(255,255,255,0.1);
            border-radius:12px; padding:16px;
            position:relative; z-index:1;
        }
        .login-left .badge-info .item {
            display:flex; align-items:center; gap:10px;
            color:rgba(255,255,255,0.8); font-size:13px;
            margin-bottom:10px;
        }
        .login-left .badge-info .item:last-child { margin-bottom:0; }
        .login-left .badge-info .item i {
            width:28px; height:28px;
            background:#f5a623;
            border-radius:8px;
            display:flex; align-items:center; justify-content:center;
            color:white; font-size:12px; flex-shrink:0;
        }

        /* Panneau droit */
        .login-right {
            width:55%;
            background:white;
            padding:50px 45px;
            display:flex;
            flex-direction:column;
            justify-content:center;
        }
        .login-right h4 {
            color:#2d2b5b; font-weight:700;
            font-size:22px; margin-bottom:6px;
        }
        .login-right .subtitle {
            color:#999; font-size:14px; margin-bottom:35px;
        }
        .form-label {
            color:#2d2b5b; font-weight:600;
            font-size:13px; margin-bottom:7px;
        }
        .form-control {
            border:2px solid #e8eaf6;
            border-radius:12px; padding:12px 16px;
            font-size:14px; color:#2d2b5b;
            transition:all 0.3s;
            background:#f8f9ff;
        }
        .form-control:focus {
            border-color:#3d3b8e;
            background:white;
            box-shadow:0 0 0 4px rgba(61,59,142,0.08);
        }
        .input-icon {
            position:relative; margin-bottom:20px;
        }
        .input-icon i {
            position:absolute; left:14px; top:50%;
            transform:translateY(-50%);
            color:#aaa; font-size:14px; z-index:1;
        }
        .input-icon .form-control {
            padding-left:40px;
        }
        .btn-login {
            width:100%;
            background:linear-gradient(135deg,#2d2b5b,#3d3b8e);
            color:white; border:none;
            border-radius:12px; padding:13px;
            font-size:15px; font-weight:600;
            cursor:pointer; transition:all 0.3s;
            margin-top:8px;
        }
        .btn-login:hover {
            background:linear-gradient(135deg,#3d3b8e,#f5a623);
            transform:translateY(-1px);
            box-shadow:0 8px 20px rgba(45,43,91,0.25);
        }
        .alert-error {
            background:#fff0f0; border:1px solid #ffcccc;
            border-radius:12px; padding:12px 16px;
            color:#c62a47; font-size:13px;
            margin-bottom:20px;
            display:flex; align-items:center; gap:8px;
        }
        .univ-footer {
            margin-top:30px; text-align:center;
            color:#bbb; font-size:12px;
        }
    </style>
</head>
<body>
    <div class="login-wrapper">

        <%-- Panneau gauche --%>
        <div class="login-left">
            <div class="logo">
                <i class="fas fa-graduation-cap fa-lg text-white"></i>
            </div>
            <h2>Plateforme universitaire</h2>
            <p>Université Mohammed Premier, Oujda</p>

            <div class="badge-info">
                <div class="item">
                    <i class="fas fa-user-shield"></i>
                    Espace Administration
                </div>
                <div class="item">
                    <i class="fas fa-chalkboard-teacher"></i>
                    Espace Professeur
                </div>
                <div class="item">
                    <i class="fas fa-user-graduate"></i>
                    Espace Étudiant
                </div>
            </div>
        </div>

        <%-- Panneau droit --%>
        <div class="login-right">
            <h4>Bienvenue </h4>
            <p class="subtitle">Connectez-vous</p>

            <%-- Erreur --%>
            <c:if test="${not empty erreur}">
                <div class="alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <c:out value="${erreur}"/>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/login" method="post">
                <label class="form-label">Adresse email</label>
                <div class="input-icon">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email" class="form-control"
                           placeholder="exemple@ump.ma" required>
                </div>

                <label class="form-label">Mot de passe</label>
                <div class="input-icon">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="motDePasse" class="form-control"
                           placeholder="••••••••" required>
                </div>

                <button type="submit" class="btn-login">
                    <i class="fas fa-sign-in-alt me-2"></i>Se connecter
                </button>
            </form>

            <div class="univ-footer">
                Université Mohammed Premier — Faculté des Sciences, Oujda<br>
                Année universitaire 2025 / 2026
            </div>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>