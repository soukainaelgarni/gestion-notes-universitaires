package servlet;

import dao.MatiereDAO;
import dao.ProfesseurDAO;
import model.Matiere;
import model.Professeur;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin/matieres")
public class MatiereServlet extends HttpServlet {

    @EJB
    private MatiereDAO matiereDAO;

    @EJB
    private ProfesseurDAO professeurDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "liste";

        switch (action) {
            case "liste":
                List<Matiere> matieres = matiereDAO.trouverTous();
                request.setAttribute("matieres", matieres);
                request.getRequestDispatcher("/WEB-INF/admin/matieres.jsp").forward(request, response);
                break;

            case "formulaire":
                String idStr = request.getParameter("id");
                if (idStr != null) {
                    Matiere m = matiereDAO.trouverParId(Integer.parseInt(idStr));
                    request.setAttribute("matiere", m);
                }
                // Liste des professeurs pour le select
                List<Professeur> professeurs = professeurDAO.trouverTous();
                request.setAttribute("professeurs", professeurs);
                request.getRequestDispatcher("/WEB-INF/admin/matiere-form.jsp").forward(request, response);
                break;

            case "supprimer":
                matiereDAO.supprimer(Integer.parseInt(request.getParameter("id")));
                response.sendRedirect(request.getContextPath() + "/admin/matieres");
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String idStr = request.getParameter("id");
        Matiere matiere = idStr != null && !idStr.isEmpty()
                ? matiereDAO.trouverParId(Integer.parseInt(idStr))
                : new Matiere();

        matiere.setLibelle(request.getParameter("libelle"));
        matiere.setSemestre(Integer.parseInt(request.getParameter("semestre")));

        String idProfStr = request.getParameter("idProfesseur");
        if (idProfStr != null && !idProfStr.isEmpty()) {
            Professeur professeur = professeurDAO.trouverParId(Integer.parseInt(idProfStr));
            matiere.setProfesseur(professeur);
        } else {
            matiere.setProfesseur(null);
        }

        if (idStr != null && !idStr.isEmpty()) {
            matiereDAO.modifier(matiere);
        } else {
            matiereDAO.ajouter(matiere);
        }

        response.sendRedirect(request.getContextPath() + "/admin/matieres");
    }
}