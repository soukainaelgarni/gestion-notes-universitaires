package etudiantServlets;

import dao.java.NoteD;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Etudiant;
import java.io.IOException;

@WebServlet("/etudiant/bulletin")
public class BulletinHtmlServlet extends HttpServlet {

    @EJB private NoteD noteDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Etudiant etudiant = (Etudiant) session.getAttribute("utilisateur");

        boolean complete = noteDAO.toutesNotesCompletes(etudiant.getId());
Double moyenne = null;
if (complete) {
    moyenne = noteDAO.moyenneGeneraleByEtudiant(etudiant.getId());
    if (moyenne != null) moyenne = Math.round(moyenne * 100.0) / 100.0; // Avec arrondi à 2 décimales (prend le calcule de noteD ,on laisse 2 nbr apres virgule)
}
req.setAttribute("moyenne", moyenne);
req.setAttribute("notesCompletes", complete);
        
     
        req.setAttribute("notes", noteDAO.findByEtudiant(etudiant.getId()));
        req.getRequestDispatcher("/WEB-INF/etudiant/bulletin.jsp").forward(req, resp);
    }
}