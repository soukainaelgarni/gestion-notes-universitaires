package dao.impl;

import dao.EtudiantDAO;
import model.Etudiant;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class EtudiantDAOImpl implements EtudiantDAO {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    @Override
    public void ajouter(Etudiant etudiant) {
        em.persist(etudiant);
    }

    @Override
    public void modifier(Etudiant etudiant) {
        em.merge(etudiant);
    }

    @Override
    public void supprimer(int id) {
        Etudiant e = em.find(Etudiant.class, id);
        if (e != null) em.remove(e);
    }

    @Override
    public Etudiant trouverParId(int id) {
        return em.find(Etudiant.class, id);
    }

    @Override
    public List<Etudiant> trouverTous() {
        return em.createQuery("SELECT e FROM Etudiant e", Etudiant.class)
                 .getResultList();
    }

    @Override
    public List<Etudiant> trouverParFiliere(Etudiant.Filiere filiere) {
        return em.createQuery("SELECT e FROM Etudiant e WHERE e.filiere = :filiere", Etudiant.class)
                 .setParameter("filiere", filiere)
                 .getResultList();
    }

    @Override
    public List<Etudiant> rechercher(String motCle) {
        String pattern = "%" + motCle.toLowerCase() + "%";
        return em.createQuery(
            "SELECT e FROM Etudiant e WHERE LOWER(e.nom) LIKE :mc OR LOWER(e.prenom) LIKE :mc OR LOWER(e.cne) LIKE :mc",
            Etudiant.class)
            .setParameter("mc", pattern)
            .getResultList();
    }
}