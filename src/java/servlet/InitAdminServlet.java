package servlet;

import dao.UtilisateurDAO;
import model.Admin;
import model.Utilisateur;
import util.PasswordUtil;
import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.annotation.PostConstruct;


@WebServlet(urlPatterns = "/init", loadOnStartup = 1)
public class InitAdminServlet extends HttpServlet {

    @EJB
    private UtilisateurDAO utilisateurDAO;

    @PostConstruct
    public void initialiser() {
        try {
            Utilisateur existant = utilisateurDAO.trouverParEmail("admin@ump.ac.ma");
            if (existant == null) {
                Admin admin = new Admin();
                admin.setNom("el garni");
                admin.setPrenom("soukaina");
                admin.setCni("FB123456");
                admin.setEmail("admin@ump.ac.ma");
                admin.setMotDePasse(PasswordUtil.hasher("admin123"));
                admin.setTelephone("0637865305");
                admin.setSexe(Utilisateur.Sexe.FEMININ);
                utilisateurDAO.ajouter(admin);
                System.out.println("Admin créé avec succès");
            } else {
                System.out.println("Admin déjà existant");
            }
        } catch (Exception e) {
            System.out.println("Erreur init admin : " + e.getMessage() + " ");
        }
    }
}