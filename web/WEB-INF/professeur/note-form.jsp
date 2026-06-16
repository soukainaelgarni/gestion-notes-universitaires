<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title><c:out value="${not empty note ? 'Modifier' : 'Ajouter'}"/> Note</title>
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
        <div class="card border-0 shadow-sm rounded-3" style="max-width:550px;margin:auto">
            <div class="card-body p-4">
                <h5 class="fw-bold mb-4">
                    <i class="fas fa-star me-2" style="color:#e94560"></i>
                    <c:out value="${not empty note ? 'Modifier' : 'Ajouter'}"/> une note
                </h5>

                <form action="${pageContext.request.contextPath}/professeur/notes" method="post">
                    <input type="hidden" name="id" value="${note.id}">
                    <input type="hidden" name="action"
                           value="${not empty note ? 'update' : 'insert'}">

                    <div class="row g-3">
                        <%-- Étudiant --%>
                        <div class="col-12">
                            <label class="form-label fw-semibold">Étudiant</label>
                            <select name="etudiant_id" class="form-select" required>
                                <option value="">— Sélectionner un étudiant —</option>
                                <c:forEach var="e" items="${etudiants}">
                                    <option value="${e.id}"
                                        ${not empty note && note.etudiant.id == e.id ? 'selected' : ''}>
                                        <c:out value="${e.prenom}"/> <c:out value="${e.nom}"/>
                                        — <c:out value="${e.cne}"/>
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <%-- Matière --%>
                        <div class="col-12">
                            <label class="form-label fw-semibold">Matière</label>
                            <select name="matiere_id" class="form-select" required>
                                <option value="">— Sélectionner une matière —</option>
                                <c:forEach var="m" items="${matieres}">
                                    <option value="${m.id}"
                                        ${not empty note && note.matiere.id == m.id ? 'selected' : ''}>
                                        <c:out value="${m.libelle}"/> — S<c:out value="${m.semestre}"/>
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <%-- Note --%>
                        <div class="col-12">
                            <label class="form-label fw-semibold">Note (0 — 20)</label>
                            <input type="number" name="valeur" class="form-control"
                                   value="<c:out value='${note.valeur}'/>"
                                   min="0" max="20" step="0.25" required>
                        </div>

                        <%-- Boutons --%>
                        <div class="col-12 d-flex gap-2 mt-2">
                            <button type="submit" class="btn px-4"
                                    style="background:#e94560;color:white;border-radius:10px">
                                <i class="fas fa-save me-2"></i>Enregistrer
                            </button>
                            <a href="${pageContext.request.contextPath}/professeur/notes"
                               class="btn btn-outline-secondary px-4" style="border-radius:10px">
                                <i class="fas fa-arrow-left me-2"></i>Annuler
                            </a>
                        </div>
                    </div>
                </form>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>