package dao.java;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.List;
import model.Note;

@Stateless
public class NoteD {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    public List<Note> findAll() {
        TypedQuery<Note> q = em.createQuery(
                "SELECT n FROM Note n ORDER BY n.id DESC",
                Note.class
        );
        return q.getResultList();
    }

    public Note findById(int id) {
        return em.find(Note.class, id);
    }

    public List<Note> findByEtudiant(int etudiantId) {
        TypedQuery<Note> q = em.createQuery(
            "SELECT n FROM Note n WHERE n.etudiant.id = :id " +
            "ORDER BY n.matiere.semestre, n.matiere.libelle",
            Note.class
        );
        q.setParameter("id", etudiantId);
        return q.getResultList();
    }
    public List<Note> findByProfesseur(int professeurId) {
    return em.createQuery(
        "SELECT n FROM Note n WHERE n.matiere.professeur.id = :id " +
        "ORDER BY n.matiere.semestre, n.matiere.libelle, n.etudiant.nom",
        Note.class)
        .setParameter("id", professeurId)
        .getResultList();
}

    // Calcule Moyenne
    public Double moyenneGeneraleByEtudiant(int etudiantId) {
        return em.createQuery(
            "SELECT AVG(n.valeur) FROM Note n WHERE n.etudiant.id = :id",
            Double.class
        )
        .setParameter("id", etudiantId)
        .getSingleResult();
    }
    public boolean toutesNotesCompletes(int etudiantId) {
    // Nombre total de matières
    Long nbMatieres = em.createQuery(
        "SELECT COUNT(m) FROM Matiere m", Long.class)
        .getSingleResult();

    // Nombre de notes de l'étudiant
    Long nbNotes = em.createQuery(
        "SELECT COUNT(n) FROM Note n WHERE n.etudiant.id = :id", Long.class)
        .setParameter("id", etudiantId)
        .getSingleResult();

    return nbNotes >= nbMatieres && nbMatieres > 0;
}

    public void create(Note n) {
        em.persist(n);
    }

    public void update(Note n) {
        em.merge(n);
    }

    public void delete(int id) {
        Note n = em.find(Note.class, id);
        if (n != null) {
            em.remove(n);
        }
    }
}