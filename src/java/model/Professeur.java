package model;

import jakarta.persistence.*;
import java.util.List;

@Entity
@Table(name = "professeur")
@DiscriminatorValue("PROFESSEUR")
public class Professeur extends Utilisateur {

    @OneToMany(mappedBy = "professeur", cascade = CascadeType.ALL, fetch = FetchType.LAZY)
    private List<Matiere> matieres;

    public Professeur() {}

    public List<Matiere> getMatieres() { return matieres; }
    public void setMatieres(List<Matiere> matieres) { this.matieres = matieres; }
}