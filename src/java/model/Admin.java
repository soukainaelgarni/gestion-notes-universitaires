package model;

import jakarta.persistence.*;

@Entity
@Table(name = "admin")
@DiscriminatorValue("ADMIN")
public class Admin extends Utilisateur {

    public Admin() {}
}