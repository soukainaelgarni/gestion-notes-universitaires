package dao.impl;

import dao.MatiereDAO;
import model.Matiere;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class MatiereDAOImpl implements MatiereDAO {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    @Override
    public void ajouter(Matiere matiere) {
        em.persist(matiere);
    }

    @Override
    public void modifier(Matiere matiere) {
        em.merge(matiere);
    }

    @Override
    public void supprimer(int id) {
        Matiere m = em.find(Matiere.class, id);
        if (m != null) em.remove(m);
    }

    @Override
    public Matiere trouverParId(int id) {
        return em.find(Matiere.class, id);
    }

    @Override
    public List<Matiere> trouverTous() {
        return em.createQuery("SELECT m FROM Matiere m", Matiere.class)
                 .getResultList();
    }

    @Override
    public List<Matiere> trouverParProfesseur(int idProfesseur) {
        return em.createQuery(
            "SELECT m FROM Matiere m WHERE m.professeur.id = :idProf", Matiere.class)
            .setParameter("idProf", idProfesseur)
            .getResultList();
    }
}