package dao.java;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import java.util.List;
import model.Etudiant;

@Stateless
public class EtudiantD {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    public List<Etudiant> findAll() {
        TypedQuery<Etudiant> q = em.createQuery(
                "SELECT e FROM Etudiant e ORDER BY e.nom, e.prenom",
                Etudiant.class
        );
        return q.getResultList();
    }

    public Etudiant findById(int id) {
        return em.find(Etudiant.class, id);
    }
}