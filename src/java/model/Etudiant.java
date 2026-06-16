package model;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "etudiant")
@DiscriminatorValue("ETUDIANT")
public class Etudiant extends Utilisateur {

    @Column(name = "cne", unique = true, nullable = false, length = 20)
    private String cne;

    @Enumerated(EnumType.STRING)
    @Column(name = "filiere", nullable = false)
    private Filiere filiere;

    @OneToMany(mappedBy = "etudiant", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Note> notes;

    public enum Filiere { M2I_S1, M2I_S2 }

    public Etudiant() {}

    public String getCne() { return cne; }
    public void setCne(String cne) { this.cne = cne; }

    public Filiere getFiliere() { return filiere; }
    public void setFiliere(Filiere filiere) { this.filiere = filiere; }

    public List<Note> getNotes() { return notes; }
    public void setNotes(List<Note> notes) { this.notes = notes; }
}
