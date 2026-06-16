package servlet;

import dao.UtilisateurDAO;
import model.Utilisateur;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import util.PasswordUtil;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @EJB
    private UtilisateurDAO utilisateurDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/WEB-INF/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String email = request.getParameter("email");
        String motDePasse = request.getParameter("motDePasse");

        Utilisateur utilisateur = utilisateurDAO.trouverParEmail(email);

        if (utilisateur != null && PasswordUtil.verifier(motDePasse, utilisateur.getMotDePasse())) {
            HttpSession session = request.getSession();
            session.setAttribute("utilisateur", utilisateur);
            session.setAttribute("role", utilisateur.getClass().getSimpleName());

            switch (utilisateur.getClass().getSimpleName()) {
    case "Admin" -> response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    case "Professeur" -> response.sendRedirect(request.getContextPath() + "/professeur/dashboard");
    case "Etudiant" -> response.sendRedirect(request.getContextPath() + "/etudiant/dashboard");
    default -> response.sendRedirect(request.getContextPath() + "/login");
}
        } 
        else {
            request.setAttribute("erreur", "Email ou mot de passe incorrect !");
            request.getRequestDispatcher("/WEB-INF/login.jsp").forward(request, response);
        }
    }
}
