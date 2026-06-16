package dao.impl;

import dao.UtilisateurDAO;
import model.Utilisateur;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import java.util.List;

@Stateless
public class UtilisateurDAOImpl implements UtilisateurDAO {

    @PersistenceContext(unitName = "GestionNotesPU")
    private EntityManager em;

    @Override
    public Utilisateur trouverParEmail(String email) {
        try {
            return em.createQuery(
                "SELECT u FROM Utilisateur u WHERE u.email = :email", Utilisateur.class)
                .setParameter("email", email)
                .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }
@Override
public void ajouter(Utilisateur utilisateur) {
    em.persist(utilisateur);
}
    @Override
    public Utilisateur trouverParId(int id) {
        return em.find(Utilisateur.class, id);
    }

    @Override
    public List<Utilisateur> trouverTous() {
        return em.createQuery("SELECT u FROM Utilisateur u", Utilisateur.class)
                 .getResultList();
    }

    @Override
    public void modifier(Utilisateur utilisateur) {
        em.merge(utilisateur);
    }

    @Override
    public void supprimer(int id) {
        Utilisateur u = em.find(Utilisateur.class, id);
        if (u != null) em.remove(u);
    }
}
