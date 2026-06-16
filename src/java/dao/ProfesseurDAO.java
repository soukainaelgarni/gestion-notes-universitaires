package dao;

import model.Professeur;
import java.util.List;

public interface ProfesseurDAO {
    void ajouter(Professeur professeur);
    void modifier(Professeur professeur);
    void supprimer(int id);
    Professeur trouverParId(int id);
    List<Professeur> trouverTous();
    List<Professeur> rechercher(String motCle);
}