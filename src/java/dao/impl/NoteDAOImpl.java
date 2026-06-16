package dao.impl;

import dao.NoteDAO;
import model.Note;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class NoteDAOImpl implements NoteDAO {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    @Override
    public void ajouter(Note note) {
        em.persist(note);
    }

    @Override
    public void modifier(Note note) {
        em.merge(note);
    }

    @Override
    public void supprimer(int id) {
        Note n = em.find(Note.class, id);
        if (n != null) em.remove(n);
    }

    @Override
    public Note trouverParId(int id) {
        return em.find(Note.class, id);
    }

    @Override
    public List<Note> trouverTous() {
        return em.createQuery("SELECT n FROM Note n", Note.class)
                 .getResultList();
    }

    @Override
    public List<Note> trouverParEtudiant(int idEtudiant) {
        return em.createQuery(
            "SELECT n FROM Note n WHERE n.etudiant.id = :idEtudiant", Note.class)
            .setParameter("idEtudiant", idEtudiant)
            .getResultList();
    }

    @Override
    public List<Note> trouverParMatiere(int idMatiere) {
        return em.createQuery(
            "SELECT n FROM Note n WHERE n.matiere.id = :idMatiere", Note.class)
            .setParameter("idMatiere", idMatiere)
            .getResultList();
    }

    @Override
    public double calculerMoyenneEtudiant(int idEtudiant) {
        Double moyenne = (Double) em.createQuery(
            "SELECT AVG(n.valeur) FROM Note n WHERE n.etudiant.id = :idEtudiant")
            .setParameter("idEtudiant", idEtudiant)
            .getSingleResult();
        return moyenne != null ? moyenne : 0.0;
    }
}
