package dao;

import model.Etudiant;
import java.util.List;

public interface EtudiantDAO {
    void ajouter(Etudiant etudiant);
    void modifier(Etudiant etudiant);
    void supprimer(int id);
    Etudiant trouverParId(int id);
    List<Etudiant> trouverTous();
    List<Etudiant> trouverParFiliere(Etudiant.Filiere filiere);
    List<Etudiant> rechercher(String motCle);
}
