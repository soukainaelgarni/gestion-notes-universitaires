package servlet;

import dao.EtudiantDAO;
import dao.MatiereDAO;
import dao.NoteDAO;
import dao.ProfesseurDAO;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class DashboardServlet extends HttpServlet {

    @EJB private ProfesseurDAO professeurDAO;
    @EJB private EtudiantDAO etudiantDAO;
    @EJB private MatiereDAO matiereDAO;
    @EJB private NoteDAO noteDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        // Compteurs
        req.setAttribute("nbProfesseurs", professeurDAO.trouverTous().size());
        req.setAttribute("nbEtudiants",   etudiantDAO.trouverTous().size());
        req.setAttribute("nbMatieres",    matiereDAO.trouverTous().size());
        req.setAttribute("nbNotes",       noteDAO.trouverTous().size());

        // Filières
        var s1 = etudiantDAO.trouverParFiliere(model.Etudiant.Filiere.M2I_S1);
        var s2 = etudiantDAO.trouverParFiliere(model.Etudiant.Filiere.M2I_S2);
        req.setAttribute("nbS1", s1.size());
        req.setAttribute("nbS2", s2.size());
        req.setAttribute("maxParFiliere", 30);

        // Activités récentes
        req.setAttribute("derniersProfesseurs", professeurDAO.trouverTous()
                .stream().limit(3).toList());
        req.setAttribute("derniersEtudiants", etudiantDAO.trouverTous()
                .stream().limit(3).toList());

        req.getRequestDispatcher("/WEB-INF/admin/dashboard.jsp").forward(req, resp);
    }
}