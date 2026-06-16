package rest;

import dao.java.NoteD;
import dao.java.EtudiantD;
import jakarta.ejb.EJB;
import jakarta.ws.rs.*;
import jakarta.ws.rs.core.MediaType;
import jakarta.ws.rs.core.Response;
import model.Note;
import model.Etudiant;
import java.util.List;
import java.util.HashMap;
import java.util.Map;
import java.util.ArrayList;

// API REST 

@Path("/notes")
@Produces(MediaType.APPLICATION_JSON)
public class NoteRestService {

    @EJB private NoteD noteDAO;
    @EJB private EtudiantD etudiantDAO;

    // GET /api/notes — toutes les notes
    @GET
    public Response getAllNotes() {
        List<Note> notes = noteDAO.findAll();
        List<Map<String, Object>> result = new ArrayList<>();

        for (Note n : notes) {
            Map<String, Object> map = new HashMap<>();
            map.put("id", n.getId());
            map.put("valeur", n.getValeur());
            map.put("etudiantId", n.getEtudiant().getId());
            map.put("etudiantNom", n.getEtudiant().getNom());
            map.put("etudiantPrenom", n.getEtudiant().getPrenom());
            map.put("etudiantCne", n.getEtudiant().getCne());
            map.put("matiere", n.getMatiere().getLibelle());
            map.put("semestre", n.getMatiere().getSemestre());
            result.add(map);
        }
        return Response.ok(result).build();
    }

    // GET /api/notes/etudiant/{cne} — notes par CNE
    @GET
    @Path("/etudiant/{cne}")
    public Response getNotesByCne(@PathParam("cne") String cne) {

        List<Etudiant> etudiants = etudiantDAO.findAll();
        Etudiant found = null;

        for (Etudiant e : etudiants) {
            if (e.getCne().equals(cne)) {
                found = e;
                break;
            }
        }

        if (found == null) {
            Map<String, Object> error = new HashMap<>();
            error.put("error", "Étudiant non trouvé");
            return Response.status(Response.Status.NOT_FOUND)
                    .entity(error).build();
        }

        List<Note> notes = noteDAO.findByEtudiant(found.getId());
        List<Map<String, Object>> result = new ArrayList<>();

        for (Note n : notes) {
            Map<String, Object> map = new HashMap<>();
            map.put("matiere", n.getMatiere().getLibelle());
            map.put("semestre", n.getMatiere().getSemestre());
            map.put("valeur", n.getValeur());
            result.add(map);
        }
        return Response.ok(result).build();
    }

    // GET /api/notes/moyenne/{cne} — moyenne par CNE
    @GET
    @Path("/moyenne/{cne}")
    public Response getMoyenneByCne(@PathParam("cne") String cne) {

        List<Etudiant> etudiants = etudiantDAO.findAll();
        Etudiant found = null;

        for (Etudiant e : etudiants) {
            if (e.getCne().equals(cne)) {
                found = e;
                break;
            }
        }

        if (found == null) {
            Map<String, Object> error = new HashMap<>();
            error.put("error", "Étudiant non trouvé");
            return Response.status(Response.Status.NOT_FOUND)
                    .entity(error).build();
        }

        Double moyenne = noteDAO.moyenneGeneraleByEtudiant(found.getId());
        Map<String, Object> result = new HashMap<>();
        result.put("cne", cne);
        result.put("nom", found.getNom());
        result.put("prenom", found.getPrenom());
        result.put("filiere", found.getFiliere());
        result.put("moyenne", moyenne != null
                ? Math.round(moyenne * 100.0) / 100.0
                : null);

        return Response.ok(result).build();
    }
}