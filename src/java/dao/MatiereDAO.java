package dao;

import model.Matiere;
import java.util.List;

public interface MatiereDAO {
    void ajouter(Matiere matiere);
    void modifier(Matiere matiere);
    void supprimer(int id);
    Matiere trouverParId(int id);
    List<Matiere> trouverTous();
    List<Matiere> trouverParProfesseur(int idProfesseur);
}