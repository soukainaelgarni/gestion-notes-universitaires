package etudiantServlets;

import dao.java.NoteD;
import jakarta.ejb.EJB;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import model.Etudiant;
import model.Note;
  import com.itextpdf.layout.borders.SolidBorder;
import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Cell;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;
import com.itextpdf.layout.properties.TextAlignment;
import com.itextpdf.layout.properties.UnitValue;
import com.itextpdf.kernel.colors.DeviceRgb;
import java.io.IOException;
import java.util.List;

@WebServlet("/etudiant/bulletin.pdf")
public class ExportBulletinServlet extends HttpServlet {

    @EJB private NoteD noteDAO;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws IOException {

        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("utilisateur") == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        Etudiant etudiant = (Etudiant) session.getAttribute("utilisateur");
        List<Note> notes = noteDAO.findByEtudiant(etudiant.getId());
        
        
        
        
      
        boolean complete = noteDAO.toutesNotesCompletes(etudiant.getId());
Double moyenne = null;
if (complete) {
    moyenne = noteDAO.moyenneGeneraleByEtudiant(etudiant.getId());
    if (moyenne != null) moyenne = Math.round(moyenne * 100.0) / 100.0;
}
        
        
        

        resp.setContentType("application/pdf");
        resp.setHeader("Content-Disposition",
            "attachment; filename=\"bulletin_" + etudiant.getNom() + ".pdf\"");

        // Couleurs
        DeviceRgb bleu     = new DeviceRgb(15, 52, 96);
        DeviceRgb rouge    = new DeviceRgb(233, 69, 96);
        DeviceRgb vert     = new DeviceRgb(39, 174, 96);
        DeviceRgb grisLight = new DeviceRgb(248, 249, 250);

        PdfWriter writer = new PdfWriter(resp.getOutputStream());
        PdfDocument pdf  = new PdfDocument(writer);

        try (Document doc = new Document(pdf)) {

            // ===== EN-TÊTE =====
            Table header = new Table(UnitValue.createPercentArray(new float[]{5, 5}))
                    .useAllAvailableWidth().setMarginBottom(15);

            Cell left = new Cell()
                    .add(new Paragraph("Université Mohammed Premier")
                            .setBold().setFontSize(13).setFontColor(bleu))
                    .add(new Paragraph("Faculté des Sciences — Oujda")
                            .setFontSize(10).setFontColor(ColorConstants.GRAY))
                    .add(new Paragraph("Année universitaire : 2025 / 2026")
                            .setFontSize(10).setFontColor(ColorConstants.GRAY))
                    .setBorder(null);

            Cell right = new Cell()
                    .add(new Paragraph("BULLETIN DE NOTES")
                            .setBold().setFontSize(14).setFontColor(rouge))
                    .add(new Paragraph("Filière : " + etudiant.getFiliere())
                            .setFontSize(10).setFontColor(ColorConstants.GRAY))
                    .setTextAlignment(TextAlignment.RIGHT)
                    .setBorder(null);

            header.addCell(left);
            header.addCell(right);
            doc.add(header);

            // Ligne séparatrice
            doc.add(new Paragraph("_".repeat(85))
                    .setFontSize(8).setFontColor(ColorConstants.LIGHT_GRAY)
                    .setMarginBottom(10));

            // ===== INFOS ÉTUDIANT =====
          

Table infoTable = new Table(UnitValue.createPercentArray(new float[]{2, 3, 2, 3}))
        .useAllAvailableWidth().setMarginBottom(20);

SolidBorder border = new SolidBorder(ColorConstants.LIGHT_GRAY, 0.5f);

infoTable.addCell(new Cell().add(new Paragraph("Nom & Prénom").setBold().setFontSize(9))
        .setBackgroundColor(grisLight).setBorder(border));
infoTable.addCell(new Cell().add(new Paragraph(
        etudiant.getPrenom() + " " + etudiant.getNom()).setFontSize(9))
        .setBorder(border));
infoTable.addCell(new Cell().add(new Paragraph("CNE").setBold().setFontSize(9))
        .setBackgroundColor(grisLight).setBorder(border));
infoTable.addCell(new Cell().add(new Paragraph(etudiant.getCne()).setFontSize(9))
        .setBorder(border));
infoTable.addCell(new Cell().add(new Paragraph("CNI").setBold().setFontSize(9))
        .setBackgroundColor(grisLight).setBorder(border));
infoTable.addCell(new Cell().add(new Paragraph(etudiant.getCni()).setFontSize(9))
        .setBorder(border));
infoTable.addCell(new Cell().add(new Paragraph("Email").setBold().setFontSize(9))
        .setBackgroundColor(grisLight).setBorder(border));
infoTable.addCell(new Cell().add(new Paragraph(etudiant.getEmail()).setFontSize(9))
        .setBorder(border));
doc.add(infoTable);

            // ===== NOTES PAR SEMESTRE =====
            for (int sem = 1; sem <= 2; sem++) {
                doc.add(new Paragraph("Semestre " + sem)
                        .setBold().setFontSize(12).setFontColor(sem == 1 ? bleu : rouge)
                        .setMarginBottom(8));

                Table table = new Table(UnitValue.createPercentArray(new float[]{3, 3, 2, 2}))
                        .useAllAvailableWidth().setMarginBottom(20);

                // En-têtes
                for (String h : new String[]{"Matière", "Professeur", "Note / 20", "Résultat"}) {
                    table.addHeaderCell(new Cell()
                            .add(new Paragraph(h).setBold().setFontSize(9))
                            .setBackgroundColor(sem == 1 ? bleu : rouge)
                            .setFontColor(ColorConstants.WHITE));
                }

                boolean hasNotes = false;
                for (Note n : notes) {
                    if (n.getMatiere().getSemestre() == sem) {
                        hasNotes = true;
                        String prof = n.getMatiere().getProfesseur() != null
                                ? n.getMatiere().getProfesseur().getPrenom() + " " +
                                  n.getMatiere().getProfesseur().getNom()
                                : "Non assigné";
                        String resultat = n.getValeur() >= 10 ? "✓ Validé" : "✗ Non validé";
                        DeviceRgb couleurNote = n.getValeur() >= 10 ? vert : rouge;

                        table.addCell(new Cell().add(new Paragraph(n.getMatiere().getLibelle())
                                .setFontSize(9)).setBackgroundColor(grisLight));
                        table.addCell(new Cell().add(new Paragraph(prof).setFontSize(9)));
                        table.addCell(new Cell().add(new Paragraph(n.getValeur() + " / 20")
                                .setBold().setFontSize(9).setFontColor(couleurNote)));
                        table.addCell(new Cell().add(new Paragraph(resultat)
                                .setFontSize(9).setFontColor(couleurNote)));
                    }
                }

                if (!hasNotes) {
                    table.addCell(new Cell(1, 4)
                            .add(new Paragraph("Aucune note pour ce semestre")
                                    .setFontSize(9).setFontColor(ColorConstants.GRAY))
                            .setTextAlignment(TextAlignment.CENTER));
                }
                doc.add(table);
            }

            // ===== MOYENNE + MENTION =====
            String mention = "—";
            String couleurMention = "";
            if (moyenne != null) {
                if      (moyenne >= 16) mention = "Très Bien";
                else if (moyenne >= 14) mention = "Bien";
                else if (moyenne >= 12) mention = "Assez Bien";
                else if (moyenne >= 10) mention = "Passable";
                else                   mention = "Insuffisant";
            }

            Table moyTable = new Table(UnitValue.createPercentArray(new float[]{5, 5}))
                    .useAllAvailableWidth();

            moyTable.addCell(new Cell()
                    .add(new Paragraph("Moyenne Générale").setBold().setFontSize(11))
                    .add(new Paragraph(moyenne != null ? moyenne + " / 20" : "— / 20")
                            .setBold().setFontSize(20)
                            .setFontColor(moyenne != null && moyenne >= 10 ? vert : rouge))
                    .setBorder(null));

            moyTable.addCell(new Cell()
                    .add(new Paragraph("Mention").setBold().setFontSize(11))
                    .add(new Paragraph(mention).setBold().setFontSize(20)
                            .setFontColor(moyenne != null && moyenne >= 10 ? vert : rouge))
                    .setTextAlignment(TextAlignment.RIGHT)
                    .setBorder(null));

            doc.add(moyTable);
        }
    }
}