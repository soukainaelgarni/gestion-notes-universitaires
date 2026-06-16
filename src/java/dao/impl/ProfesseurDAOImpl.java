package dao.impl;

import dao.ProfesseurDAO;
import model.Professeur;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class ProfesseurDAOImpl implements ProfesseurDAO {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    @Override
    public void ajouter(Professeur professeur) {
        em.persist(professeur);
    }

    @Override
    public void modifier(Professeur professeur) {
        em.merge(professeur);
    }

    @Override
    public void supprimer(int id) {
        Professeur p = em.find(Professeur.class, id);
        if (p != null) em.remove(p);
    }

    @Override
    public Professeur trouverParId(int id) {
        return em.find(Professeur.class, id);
    }

    @Override
    public List<Professeur> trouverTous() {
        return em.createQuery("SELECT p FROM Professeur p", Professeur.class)
                 .getResultList();
    }

    @Override
    public List<Professeur> rechercher(String motCle) {
        String pattern = "%" + motCle.toLowerCase() + "%";
        return em.createQuery(
            "SELECT p FROM Professeur p WHERE LOWER(p.nom) LIKE :mc OR LOWER(p.prenom) LIKE :mc OR LOWER(p.email) LIKE :mc",
            Professeur.class)
            .setParameter("mc", pattern)
            .getResultList();
    }
}