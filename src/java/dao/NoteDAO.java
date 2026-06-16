package dao;

import model.Note;
import java.util.List;

public interface NoteDAO {
    void ajouter(Note note);
    void modifier(Note note);
    void supprimer(int id);
    Note trouverParId(int id);
    List<Note> trouverTous();
    List<Note> trouverParEtudiant(int idEtudiant);
    List<Note> trouverParMatiere(int idMatiere);
    double calculerMoyenneEtudiant(int idEtudiant);
}