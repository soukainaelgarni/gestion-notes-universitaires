package servlet;

import dao.ProfesseurDAO;
import model.Professeur;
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

@WebServlet("/admin/professeurs")
public class ProfesseurServlet extends HttpServlet {

    @EJB
    private ProfesseurDAO professeurDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "liste";

        switch (action) {
            case "liste":
                String motCle = request.getParameter("recherche");
                List<Professeur> professeurs;
                if (motCle != null && !motCle.trim().isEmpty()) {
                    professeurs = professeurDAO.rechercher(motCle);
                } else {
                    professeurs = professeurDAO.trouverTous();
                }
                request.setAttribute("professeurs", professeurs);
                request.getRequestDispatcher("/WEB-INF/admin/professeurs.jsp").forward(request, response);
                break;

            case "formulaire":
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    Professeur p = professeurDAO.trouverParId(Integer.parseInt(idStr));
                    request.setAttribute("professeur", p);
                }
                request.getRequestDispatcher("/WEB-INF/admin/professeur-form.jsp").forward(request, response);
                break;

            case "supprimer":
                professeurDAO.supprimer(Integer.parseInt(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/admin/professeurs");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        Professeur professeur = idStr != null && !idStr.isEmpty()
                ? professeurDAO.trouverParId(Integer.parseInt(idStr))
                : new Professeur();

        professeur.setNom(request.getParameter("nom"));
        professeur.setPrenom(request.getParameter("prenom"));
        professeur.setCni(request.getParameter("cni"));
        professeur.setEmail(request.getParameter("email"));
        professeur.setTelephone(request.getParameter("telephone"));
        professeur.setAdresse(request.getParameter("adresse"));
        professeur.setLieuNaissance(request.getParameter("lieuNaissance"));
        professeur.setSexe(Utilisateur.Sexe.valueOf(request.getParameter("sexe")));
        String dateStr = request.getParameter("dateNaissance");
        if (dateStr != null && !dateStr.isEmpty())
            professeur.setDateNaissance(LocalDate.parse(dateStr));

        if (idStr != null && !idStr.isEmpty()) {
            if (request.getParameter("motDePasse") != null && !request.getParameter("motDePasse").isEmpty())
    professeur.setMotDePasse(PasswordUtil.hasher(request.getParameter("motDePasse")));
            professeurDAO.modifier(professeur);
        } else {
            professeur.setMotDePasse(PasswordUtil.hasher(request.getParameter("motDePasse")));
            professeurDAO.ajouter(professeur);
        }

        response.sendRedirect(request.getContextPath() + "/admin/professeurs");
    }
}
