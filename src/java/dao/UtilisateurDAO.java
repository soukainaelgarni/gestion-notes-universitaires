package dao;

import model.Utilisateur;
import java.util.List;

public interface UtilisateurDAO {
    Utilisateur trouverParEmail(String email);
    Utilisateur trouverParId(int id);
    List<Utilisateur> trouverTous();
    void ajouter(Utilisateur utilisateur);
    void modifier(Utilisateur utilisateur);
    void supprimer(int id);
}
