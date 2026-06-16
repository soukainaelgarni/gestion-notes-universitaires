<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Professeurs — GestionNotes</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="sidebar.jsp" %>

    <div class="main-content">
        <div class="topbar">
            <h6><i class="fas fa-chalkboard-teacher me-2" style="color:#e94560"></i>Gestion des Professeurs</h6>
        </div>

        <div class="p-4">
            <div class="card border-0 shadow-sm rounded-3 mb-4">
                <div class="card-body d-flex align-items-center justify-content-between gap-3">
                    <form method="get" action="${pageContext.request.contextPath}/admin/professeurs"
                          class="d-flex gap-2 flex-grow-1">
                        <input type="hidden" name="action" value="liste">
                        <input type="text" name="recherche" class="form-control"
                               placeholder="Rechercher par nom, prénom, email..."
                               value="<c:out value='${param.recherche}'/>">
                        <button type="submit" class="btn" style="background:#e94560;color:white;white-space:nowrap">
                            <i class="fas fa-search me-1"></i>Rechercher
                        </button>
                    </form>
                    <a href="${pageContext.request.contextPath}/admin/professeurs?action=formulaire"
                       class="btn" style="background:#1a1a2e;color:white;white-space:nowrap">
                        <i class="fas fa-plus me-1"></i>Ajouter
                    </a>
                </div>
            </div>

            <div class="card border-0 shadow-sm rounded-3">
                <div class="card-body p-0">
                    <table class="table table-hover mb-0">
                        <thead style="background:#f8f9fa">
                            <tr>
                                <th class="px-4 py-3">#</th>
                                <th>Nom & Prénom</th>
                                <th>CNI</th>
                                <th>Email</th>
                                <th>Téléphone</th>
                                <th>Sexe</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty professeurs}">
                                    <tr>
                                        <td colspan="7" class="text-center py-5 text-muted">
                                            <i class="fas fa-inbox fa-2x mb-2 d-block"></i>
                                            Aucun professeur trouvé
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="p" items="${professeurs}" varStatus="s">
                                        <tr>
                                            <td class="px-4">${s.index + 1}</td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width:35px;height:35px;background:linear-gradient(135deg,#e94560,#c62a47);border-radius:50%"
                                                         class="d-flex align-items-center justify-content-center text-white fw-bold">
                                                        <c:out value="${fn:substring(p.prenom, 0, 1)}"/>
                                                    </div>
                                                    <div class="fw-semibold">
                                                        <c:out value="${p.prenom}"/> <c:out value="${p.nom}"/>
                                                    </div>
                                                </div>
                                            </td>
                                            <td><c:out value="${p.cni}"/></td>
                                            <td><c:out value="${p.email}"/></td>
                                            <td><c:out value="${p.telephone}"/></td>
                                            <td><c:out value="${p.sexe}"/></td>
                                            <td class="text-center">
                                                <a href="${pageContext.request.contextPath}/admin/professeurs?action=formulaire&id=${p.id}"
                                                   class="btn btn-sm btn-outline-primary me-1">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/professeurs?action=supprimer&id=${p.id}"
                                                   class="btn btn-sm btn-outline-danger"
                                                   onclick="return confirm('Supprimer ce professeur ?')">
                                                    <i class="fas fa-trash"></i>
                                                </a>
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
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>