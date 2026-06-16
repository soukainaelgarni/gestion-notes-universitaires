<%-- 
    Document   : matieres
    Created on : 20 févr. 2026, 17:09:31
    Author     : XPS
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Matières</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="sidebar.jsp" %>

    <div class="main-content">
        <div class="topbar">
            <h6><i class="fas fa-book me-2" style="color:#27ae60"></i>Gestion des Matières</h6>
        </div>

        <div class="p-4">
            <div class="card border-0 shadow-sm rounded-3 mb-4">
                <div class="card-body d-flex align-items-center justify-content-between gap-3">
                    <form method="get" action="${pageContext.request.contextPath}/admin/matieres"
                          class="d-flex gap-2 flex-grow-1">
                        <input type="hidden" name="action" value="liste">
                        <input type="text" name="recherche" class="form-control"
                               placeholder="Rechercher par libellé..."
                               value="<c:out value='${param.recherche}'/>">
                        <button type="submit" class="btn" style="background:#27ae60;color:white;white-space:nowrap">
                            <i class="fas fa-search me-1"></i>Rechercher
                        </button>
                    </form>
                    <a href="${pageContext.request.contextPath}/admin/matieres?action=formulaire"
                       class="btn" style="background:#e94560;color:white;white-space:nowrap">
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
                                <th>Libellé</th>
                                <th>Semestre</th>
                                <th>Professeur</th>
                                <th class="text-center">Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty matieres}">
                                    <tr>
                                        <td colspan="5" class="text-center py-5 text-muted">
                                            <i class="fas fa-inbox fa-2x mb-2 d-block"></i>
                                            Aucune matière trouvée
                                        </td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="m" items="${matieres}" varStatus="s">
                                        <tr>
                                            <td class="px-4">${s.index + 1}</td>
                                            <td>
                                                <div class="d-flex align-items-center gap-2">
                                                    <div style="width:35px;height:35px;background:linear-gradient(135deg,#27ae60,#1e8449);border-radius:50%"
                                                         class="d-flex align-items-center justify-content-center text-white fw-bold">
                                                        <c:out value="${fn:substring(m.libelle, 0, 1)}"/>
                                                    </div>
                                                    <div class="fw-semibold">
                                                        <c:out value="${m.libelle}"/>
                                                    </div>
                                                </div>
                                            </td>
                                            <td>
                                                <span class="badge" style="background:#0f3460">
                                                    Semestre <c:out value="${m.semestre}"/>
                                                </span>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${m.professeur != null}">
                                                        <c:out value="${m.professeur.prenom}"/>
                                                        <c:out value="${m.professeur.nom}"/>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="text-muted">Non assigné</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                            <td class="text-center">
                                                <a href="${pageContext.request.contextPath}/admin/matieres?action=formulaire&id=${m.id}"
                                                   class="btn btn-sm btn-outline-primary me-1">
                                                    <i class="fas fa-edit"></i>
                                                </a>
                                                <a href="${pageContext.request.contextPath}/admin/matieres?action=supprimer&id=${m.id}"
                                                   class="btn btn-sm btn-outline-danger"
                                                   onclick="return confirm('Supprimer cette matière ?')">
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