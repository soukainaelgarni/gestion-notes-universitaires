<%-- 
    Document   : etudiant-form
    Created on : 20 févr. 2026, 16:38:13
    Author     : XPS
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title><c:out value="${not empty etudiant ? 'Modifier' : 'Ajouter'}"/> Étudiant</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <%@ include file="sidebar.jsp" %>

    <div class="main-content">
        <div class="topbar">
            <h6><i class="fas fa-user-graduate me-2" style="color:#0f3460"></i>
                <c:out value="${not empty etudiant ? 'Modifier' : 'Ajouter'}"/> un Étudiant
            </h6>
        </div>

        <div class="p-4">
            <div class="card border-0 shadow-sm rounded-3" style="max-width:800px;margin:auto">
                <div class="card-body p-4">
                    <form action="${pageContext.request.contextPath}/admin/etudiants" method="post">
                        <input type="hidden" name="id" value="${etudiant.id}">

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Nom</label>
                                <input type="text" name="nom" class="form-control"
                                       value="<c:out value='${etudiant.nom}'/>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Prénom</label>
                                <input type="text" name="prenom" class="form-control"
                                       value="<c:out value='${etudiant.prenom}'/>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">CNI</label>
                                <input type="text" name="cni" class="form-control"
                                       value="<c:out value='${etudiant.cni}'/>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">CNE</label>
                                <input type="text" name="cne" class="form-control"
                                       value="<c:out value='${etudiant.cne}'/>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Email</label>
                                <input type="email" name="email" class="form-control"
                                       value="<c:out value='${etudiant.email}'/>" required>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Mot de passe</label>
                                <input type="password" name="motDePasse" class="form-control"
                                       placeholder="${not empty etudiant ? 'Laisser vide pour ne pas changer' : ''}">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Téléphone</label>
                                <input type="text" name="telephone" class="form-control"
                                       value="<c:out value='${etudiant.telephone}'/>">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Filière</label>
                                <select name="filiere" class="form-select" required>
                                    <option value="M2I_S1" ${etudiant.filiere == 'M2I_S1' ? 'selected' : ''}>M2I S1</option>
                                    <option value="M2I_S2" ${etudiant.filiere == 'M2I_S2' ? 'selected' : ''}>M2I S2</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Sexe</label>
                                <select name="sexe" class="form-select" required>
                                    <option value="MASCULIN" ${etudiant.sexe == 'MASCULIN' ? 'selected' : ''}>Masculin</option>
                                    <option value="FEMININ" ${etudiant.sexe == 'FEMININ' ? 'selected' : ''}>Féminin</option>
                                </select>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Date de naissance</label>
                                <input type="date" name="dateNaissance" class="form-control"
                                       value="<c:out value='${etudiant.dateNaissance}'/>">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-semibold">Lieu de naissance</label>
                                <input type="text" name="lieuNaissance" class="form-control"
                                       value="<c:out value='${etudiant.lieuNaissance}'/>">
                            </div>
                            <div class="col-md-12">
                                <label class="form-label fw-semibold">Adresse</label>
                                <input type="text" name="adresse" class="form-control"
                                       value="<c:out value='${etudiant.adresse}'/>">
                            </div>
                        </div>

                        <div class="d-flex gap-2 mt-4">
                            <button type="submit" class="btn px-4" style="background:#e94560;color:white">
                                <i class="fas fa-save me-2"></i>Enregistrer
                            </button>
                            <a href="${pageContext.request.contextPath}/admin/etudiants"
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