package rest;

import dao.java.EtudiantD;
import jakarta.ejb.EJB;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import model.Etudiant;
import java.util.List;
import java.util.HashMap;
import java.util.Map;
import java.util.ArrayList;
   // groupes
@Path("/etudiants")
@Produces(MediaType.APPLICATION_JSON)
public class EtudiantRestService {

    @EJB private EtudiantD etudiantDAO;

    // GET /api/etudiants — tous les étudiants
    @GET
    public Response getAllEtudiants() {
        List<Etudiant> etudiants = etudiantDAO.findAll();
        List<Map<String, Object>> result = new ArrayList<>();

        for (Etudiant e : etudiants) {
            Map<String, Object> map = new HashMap<>();
            map.put("id", e.getId());
            map.put("nom", e.getNom());
            map.put("prenom", e.getPrenom());
            map.put("cne", e.getCne());
            map.put("email", e.getEmail());
            map.put("filiere", e.getFiliere());
            result.add(map);
        }
        return Response.ok(result).build();
    }

    // GET /api/etudiants/groupe/{filiere} — par groupe
    @GET
    @Path("/groupe/{filiere}")
    public Response getEtudiantsByGroupe(@PathParam("filiere") String filiere) {

        List<Etudiant> etudiants = etudiantDAO.findAll();
        List<Map<String, Object>> result = new ArrayList<>();

        for (Etudiant e : etudiants) {
            if (e.getFiliere().toString().equals(filiere)) {
                Map<String, Object> map = new HashMap<>();
                map.put("id", e.getId());
                map.put("nom", e.getNom());
                map.put("prenom", e.getPrenom());
                map.put("cne", e.getCne());
                map.put("email", e.getEmail());
                map.put("filiere", e.getFiliere());
                result.add(map);
            }
        }

        if (result.isEmpty()) {
            Map<String, Object> error = new HashMap<>();
            error.put("error", "Groupe non trouvé ou vide");
            return Response.status(Response.Status.NOT_FOUND)
                    .entity(error).build();
        }

        return Response.ok(result).build();
    }
   
}

