package dao.java;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.List;
import model.Matiere;

@Stateless
public class MatiereD {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    public List<Matiere> findAll() {
        TypedQuery<Matiere> q = em.createQuery(
                "SELECT m FROM Matiere m ORDER BY m.libelle",
                Matiere.class
        );
        return q.getResultList();
    }

    public Matiere findById(int id) {
        return em.find(Matiere.class, id);
    }

    public List<Matiere> findByProfesseur(int professeurId) {
        return em.createQuery(
            "SELECT m FROM Matiere m WHERE m.professeur.id = :id " +
            "ORDER BY m.semestre, m.libelle",
            Matiere.class)
            .setParameter("id", professeurId)
            .getResultList();
    }

}  