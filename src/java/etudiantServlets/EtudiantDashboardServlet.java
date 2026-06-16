package etudiantServlets;

import dao.java.NoteD;
import dao.java.MatiereD;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Etudiant;
import java.io.IOException;

@WebServlet("/etudiant/dashboard")
public class EtudiantDashboardServlet extends HttpServlet {

    @EJB private NoteD noteDAO;
    @EJB private MatiereD matiereDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Etudiant etudiant = (Etudiant) session.getAttribute("utilisateur");

        // Notes de l'étudiant
        int nbNotes = noteDAO.findByEtudiant(etudiant.getId()).size();

        // Moyenne générale
        boolean complete = noteDAO.toutesNotesCompletes(etudiant.getId());
Double moyenne = null;
if (complete) {
    moyenne = noteDAO.moyenneGeneraleByEtudiant(etudiant.getId());
    if (moyenne != null) moyenne = Math.round(moyenne * 100.0) / 100.0;
}
req.setAttribute("moyenne", moyenne);
req.setAttribute("notesCompletes", complete);
        
        // Nombre de matières de sa filière
        int nbMatieres = matiereDAO.findAll().size();
        req.setAttribute("nbNotes", nbNotes);
        req.setAttribute("moyenne", moyenne);
        req.setAttribute("nbMatieres", nbMatieres);
        req.getRequestDispatcher("/WEB-INF/etudiant/dashboard.jsp").forward(req, resp);
    }
}