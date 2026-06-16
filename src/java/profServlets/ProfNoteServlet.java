package profServlets;

import dao.java.EtudiantD;
import dao.java.MatiereD;
import dao.java.NoteD;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Etudiant;
import model.Matiere;
import model.Note;
import model.Professeur;
import java.io.IOException;

@WebServlet("/professeur/notes")
public class ProfNoteServlet extends HttpServlet {

    @EJB private NoteD noteDAO;
    @EJB private EtudiantD etudiantDAO;
    @EJB private MatiereD matiereDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Professeur prof = (Professeur) session.getAttribute("utilisateur");
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new" -> {
                req.setAttribute("etudiants", etudiantDAO.findAll());
                req.setAttribute("matieres", matiereDAO.findByProfesseur(prof.getId()));
                req.getRequestDispatcher("/WEB-INF/professeur/note-form.jsp").forward(req, resp);
            }
            case "edit" -> {
                int id = Integer.parseInt(req.getParameter("id"));
                req.setAttribute("note", noteDAO.findById(id));
                req.setAttribute("etudiants", etudiantDAO.findAll());
                req.setAttribute("matieres", matiereDAO.findByProfesseur(prof.getId()));
                req.getRequestDispatcher("/WEB-INF/professeur/note-form.jsp").forward(req, resp);
            }
            default -> {
                req.setAttribute("notes", noteDAO.findByProfesseur(prof.getId()));
                req.getRequestDispatcher("/WEB-INF/professeur/notes.jsp").forward(req, resp);
            }
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) action = "insert";

        if ("delete".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            noteDAO.delete(id);
            resp.sendRedirect(req.getContextPath() + "/professeur/notes");
            return;
        }

        double valeur = Double.parseDouble(req.getParameter("valeur"));
        int etudiantId = Integer.parseInt(req.getParameter("etudiant_id"));
        int matiereId = Integer.parseInt(req.getParameter("matiere_id"));

        Etudiant e = etudiantDAO.findById(etudiantId);
        Matiere m = matiereDAO.findById(matiereId);

        if ("update".equals(action)) {
            int id = Integer.parseInt(req.getParameter("id"));
            Note n = noteDAO.findById(id);
            n.setValeur(valeur);
            n.setEtudiant(e);
            n.setMatiere(m);
            noteDAO.update(n);
        } else {
            Note n = new Note();
            n.setValeur(valeur);
            n.setEtudiant(e);
            n.setMatiere(m);
            noteDAO.create(n);
        }

        resp.sendRedirect(req.getContextPath() + "/professeur/notes");
    }
}