package servlet;

import dao.EtudiantDAO;
import model.Etudiant;
import model.Utilisateur;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import util.PasswordUtil;

@WebServlet("/admin/etudiants")
public class EtudiantServlet extends HttpServlet {

    @EJB
    private EtudiantDAO etudiantDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "liste";

        switch (action) {
            case "liste" -> {
                String motCle = request.getParameter("recherche");
                List<Etudiant> etudiants;
                if (motCle != null && !motCle.trim().isEmpty()) {
                    etudiants = etudiantDAO.rechercher(motCle);
                } else {
                    etudiants = etudiantDAO.trouverTous();
                }
                request.setAttribute("etudiants", etudiants);
                request.getRequestDispatcher("/WEB-INF/admin/etudiants.jsp").forward(request, response);
            }

            case "formulaire" -> {
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    Etudiant e = etudiantDAO.trouverParId(Integer.parseInt(idStr));
                    request.setAttribute("etudiant", e);
                }
                request.getRequestDispatcher("/WEB-INF/admin/etudiant-form.jsp").forward(request, response);
            }

            case "supprimer" -> {
                etudiantDAO.supprimer(Integer.parseInt(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/admin/etudiants");
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        Etudiant etudiant = idStr != null && !idStr.isEmpty()
                ? etudiantDAO.trouverParId(Integer.parseInt(idStr))
                : new Etudiant();

        etudiant.setNom(request.getParameter("nom"));
        etudiant.setPrenom(request.getParameter("prenom"));
        etudiant.setCni(request.getParameter("cni"));
        etudiant.setCne(request.getParameter("cne"));
        etudiant.setEmail(request.getParameter("email"));
        etudiant.setTelephone(request.getParameter("telephone"));
        etudiant.setAdresse(request.getParameter("adresse"));
        etudiant.setLieuNaissance(request.getParameter("lieuNaissance"));
        etudiant.setSexe(Utilisateur.Sexe.valueOf(request.getParameter("sexe")));
        etudiant.setFiliere(Etudiant.Filiere.valueOf(request.getParameter("filiere")));
        String dateStr = request.getParameter("dateNaissance");
        if (dateStr != null && !dateStr.isEmpty())
            etudiant.setDateNaissance(LocalDate.parse(dateStr));

        if (idStr != null && !idStr.isEmpty()) {
            if (request.getParameter("motDePasse") != null && !request.getParameter("motDePasse").isEmpty())
                etudiant.setMotDePasse(PasswordUtil.hasher(request.getParameter("motDePasse")));
            etudiantDAO.modifier(etudiant);
        } else {
            etudiant.setMotDePasse(PasswordUtil.hasher(request.getParameter("motDePasse")));
            etudiantDAO.ajouter(etudiant);
        }

        response.sendRedirect(request.getContextPath() + "/admin/etudiants");
    }
}