package profServlets;

import dao.java.NoteD;
import dao.java.MatiereD;
import dao.java.EtudiantD;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Professeur;
import java.io.IOException;

@WebServlet("/professeur/dashboard")
public class ProfDashboardServlet extends HttpServlet {

    @EJB private NoteD noteDAO;
    @EJB private MatiereD matiereDAO;
    @EJB private EtudiantD etudiantDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Professeur prof = (Professeur) session.getAttribute("utilisateur");

        req.setAttribute("nbNotes", noteDAO.findByProfesseur(prof.getId()).size());
        req.setAttribute("nbMatieres", matiereDAO.findByProfesseur(prof.getId()).size());
        req.setAttribute("nbEtudiants", etudiantDAO.findAll().size());

        req.getRequestDispatcher("/WEB-INF/professeur/dashboard.jsp").forward(req, resp);
    }
}