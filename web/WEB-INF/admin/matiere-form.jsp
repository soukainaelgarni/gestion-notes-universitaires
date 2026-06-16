<%-- 
    Document   : matiere-form
    Created on : 20 févr. 2026, 17:10:37
    Author     : XPS
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title><c:out value="${not empty matiere ? 'Modifier' : 'Ajouter'}"/> Matière</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="sidebar.jsp" %>
    <div class="main-content">
        <div class="topbar">
            <h6><i class="fas fa-book me-2" style="color:#27ae60"></i>
                <c:out value="${not empty matiere ? 'Modifier' : 'Ajouter'}"/> une Matière
            </h6>
        </div>
        <div class="p-4">
            <div class="card border-0 shadow-sm rounded-3" style="max-width:600px;margin:auto">
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/admin/matieres" method="post">
                        <input type="hidden" name="id" value="${matiere.id}">
                        <div class="row g-3">
                            <div class="col-12">
                                <label class="form-label fw-semibold">Libellé</label>
                                <input type="text" name="libelle" class="form-control"
                                       value="<c:out value='${matiere.libelle}'/>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Semestre</label>
                                <select name="semestre" class="form-select" required>
                                    <option value="1" ${matiere.semestre == 1 ? 'selected' : ''}>Semestre 1</option>
                                    <option value="2" ${matiere.semestre == 2 ? 'selected' : ''}>Semestre 2</option>
                                    <option value="3" ${matiere.semestre == 3 ? 'selected' : ''}>Semestre 3</option>
                                    <option value="4" ${matiere.semestre == 4 ? 'selected' : ''}>Semestre 4</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Professeur</label>
                                <select name="idProfesseur" class="form-select">
                                    <option value="">— Non assigné —</option>
                                    <c:forEach var="p" items="${professeurs}">
                                        <option value="${p.id}"
                                            ${matiere.professeur != null && matiere.professeur.id == p.id ? 'selected' : ''}>
                                            <c:out value="${p.prenom}"/> <c:out value="${p.nom}"/>
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="d-flex gap-2 mt-4">
                            <button type="submit" class="btn px-4" style="background:#e94560;color:white">
                                <i class="fas fa-save me-2"></i>Enregistrer
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/matieres"
                               class="btn btn-outline-secondary px-4">
                                <i class="fas fa-arrow-left me-2"></i>Annuler
                            </a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>