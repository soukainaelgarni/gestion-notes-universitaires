package servlet;

import dao.EtudiantDAO;
import dao.ProfesseurDAO;
import dao.MatiereDAO;
import model.Etudiant;
import model.Professeur;
import model.Matiere;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import com.itextpdf.kernel.pdf.PdfDocument;
import com.itextpdf.kernel.pdf.PdfWriter;
import com.itextpdf.layout.properties.TextAlignment;
import com.itextpdf.layout.Document;
import com.itextpdf.layout.element.Paragraph;
import com.itextpdf.layout.element.Table;
import com.itextpdf.layout.element.Cell;
import com.itextpdf.kernel.colors.ColorConstants;
import com.itextpdf.layout.properties.UnitValue;
import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/admin/export")
public class ExportServlet extends HttpServlet {

    @EJB private EtudiantDAO etudiantDAO;
    @EJB private ProfesseurDAO professeurDAO;
    @EJB private MatiereDAO matiereDAO;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String type = request.getParameter("type");
        String data = request.getParameter("data") != null ? request.getParameter("data") : "etudiants";

        if ("csv".equals(type)) {
            exportCSV(request, response, data);
        } else if ("pdf".equals(type)) {
            exportPDF(request, response, data);
        }
    }

    // ===================== EXPORT CSV =====================
    private void exportCSV(HttpServletRequest request, HttpServletResponse response, String data)
            throws IOException {

        response.setContentType("text/csv; charset=UTF-8");
        response.setCharacterEncoding("UTF-8");

        switch (data) {
            case "professeurs":
                response.setHeader("Content-Disposition", "attachment; filename=professeurs.csv");
                PrintWriter pw = response.getWriter();
                pw.println("ID,Nom,Prénom,CNI,Email,Téléphone,Sexe");
                for (Professeur p : professeurDAO.trouverTous()) {
                    pw.println(p.getId() + "," + p.getNom() + "," + p.getPrenom() + ","
                            + p.getCni() + "," + p.getEmail() + ","
                            + (p.getTelephone() != null ? p.getTelephone() : "") + ","
                            + p.getSexe());
                }
                break;

            case "matieres":
                response.setHeader("Content-Disposition", "attachment; filename=matieres.csv");
                PrintWriter pwm = response.getWriter();
                pwm.println("ID,Libellé,Semestre,Professeur");
                for (Matiere m : matiereDAO.trouverTous()) {
                    String prof = m.getProfesseur() != null
                            ? m.getProfesseur().getPrenom() + " " + m.getProfesseur().getNom()
                            : "Non assigné";
                    pwm.println(m.getId() + "," + m.getLibelle() + "," + m.getSemestre() + "," + prof);
                }
                break;

            default: // etudiants
                response.setHeader("Content-Disposition", "attachment; filename=etudiants.csv");
                PrintWriter pwe = response.getWriter();
                pwe.println("ID,Nom,Prénom,CNI,CNE,Email,Filière,Sexe");
                for (Etudiant e : etudiantDAO.trouverTous()) {
                    pwe.println(e.getId() + "," + e.getNom() + "," + e.getPrenom() + ","
                            + e.getCni() + "," + e.getCne() + "," + e.getEmail() + ","
                            + e.getFiliere() + "," + e.getSexe());
                }
                break;
        }
    }

    // ===================== EXPORT PDF =====================
    private void exportPDF(HttpServletRequest request, HttpServletResponse response, String data)
        throws IOException {

    response.setContentType("application/pdf");
    response.setHeader("Content-Disposition", "attachment; filename=rapport.pdf");

    PdfWriter writer = new PdfWriter(response.getOutputStream());
    PdfDocument pdf = new PdfDocument(writer);

    try (Document document = new Document(pdf)) {

        // ===== EN-TÊTE =====
        Table header = new Table(UnitValue.createPercentArray(new float[]{5, 5}))
                .useAllAvailableWidth()
                .setMarginBottom(20);

        // Gauche — Université
        Cell left = new Cell()
                .add(new Paragraph("Université Mohammed Premier").setBold().setFontSize(13))
                .add(new Paragraph("Faculté des Sciences").setFontSize(11))
                .add(new Paragraph("Oujda").setFontSize(11))
                .setBorder(null);

        // Droite — Année universitaire
        Cell right = new Cell()
                .add(new Paragraph("Année Universitaire").setFontSize(11))
                .add(new Paragraph("2025 / 2026").setBold().setFontSize(13))
                .setTextAlignment(com.itextpdf.layout.properties.TextAlignment.RIGHT)
                .setBorder(null);

        header.addCell(left);
        header.addCell(right);
        document.add(header);

        // Ligne séparatrice
        document.add(new Paragraph("_____________________________________________" +
                "________________________________________________________")
                .setFontSize(8).setMarginBottom(15));

        switch (data) {
           case "professeurs" -> {
    document.add(new Paragraph("Liste des Professeurs")
            .setBold().setFontSize(16)
            .setTextAlignment(TextAlignment.CENTER)
            .setMarginBottom(15));

    Table table = new Table(UnitValue.createPercentArray(new float[]{1, 2, 2, 2, 3}))
            .useAllAvailableWidth().setMarginBottom(20);

    for (String h : new String[]{"#", "Nom", "Prénom", "CNI", "Email"}) {
        table.addHeaderCell(new Cell()
                .add(new Paragraph(h).setBold().setFontSize(9))
                .setBackgroundColor(ColorConstants.LIGHT_GRAY));
    }

    java.util.List<Professeur> profs = professeurDAO.trouverTous();

    if (profs.isEmpty()) {
        table.addCell(new Cell(1, 5)
                .add(new Paragraph("Aucun professeur trouvé").setFontSize(9)));
    } else {
        for (int i = 0; i < profs.size(); i++) {
            Professeur p = profs.get(i);
            table.addCell(new Cell().add(new Paragraph(String.valueOf(i + 1)).setFontSize(9)));
            table.addCell(new Cell().add(new Paragraph(p.getNom() != null ? p.getNom() : "—").setFontSize(9)));
            table.addCell(new Cell().add(new Paragraph(p.getPrenom() != null ? p.getPrenom() : "—").setFontSize(9)));
            table.addCell(new Cell().add(new Paragraph(p.getCni() != null ? p.getCni() : "—").setFontSize(9)));
            table.addCell(new Cell().add(new Paragraph(p.getEmail() != null ? p.getEmail() : "—").setFontSize(9)));
        }
    }
    document.add(table);
}

            case "matieres" -> {
                document.add(new Paragraph("Liste des Matières")
                        .setBold().setFontSize(16)
                        .setTextAlignment(com.itextpdf.layout.properties.TextAlignment.CENTER)
                        .setMarginBottom(15));

                for (int sem = 1; sem <= 2; sem++) {
                    document.add(new Paragraph("Semestre " + sem)
                            .setBold().setFontSize(13)
                            .setFontColor(ColorConstants.DARK_GRAY)
                            .setMarginBottom(8));

                    Table tableM = new Table(UnitValue.createPercentArray(new float[]{1, 3, 3}))
                            .useAllAvailableWidth().setMarginBottom(20);

                    for (String h : new String[]{"#", "Libellé", "Professeur"}) {
                        tableM.addHeaderCell(new Cell().add(new Paragraph(h).setBold())
                                .setBackgroundColor(ColorConstants.LIGHT_GRAY));
                    }

                    int k = 1;
                    for (Matiere m : matiereDAO.trouverTous()) {
                        if (m.getSemestre() == sem) {
                            String prof = m.getProfesseur() != null
                                    ? m.getProfesseur().getPrenom() + " " + m.getProfesseur().getNom()
                                    : "Non assigné";
                            tableM.addCell(String.valueOf(k++));
                            tableM.addCell(m.getLibelle());
                            tableM.addCell(prof);
                        }
                    }
                    document.add(tableM);
                }
            }

            default -> { // etudiants
                document.add(new Paragraph("Liste des Étudiants")
                        .setBold().setFontSize(16)
                        .setTextAlignment(com.itextpdf.layout.properties.TextAlignment.CENTER)
                        .setMarginBottom(15));

                // M2I S1
                document.add(new Paragraph("Filière M2I — Semestre 1")
                        .setBold().setFontSize(13)
                        .setFontColor(ColorConstants.DARK_GRAY)
                        .setMarginBottom(8));

                Table tableS1 = new Table(UnitValue.createPercentArray(new float[]{1, 2, 2, 2, 3}))
                        .useAllAvailableWidth().setMarginBottom(20);

                for (String h : new String[]{"#", "Nom", "Prénom", "CNE", "Email"}) {
                    tableS1.addHeaderCell(new Cell().add(new Paragraph(h).setBold())
                            .setBackgroundColor(ColorConstants.LIGHT_GRAY));
                }

                int a = 1;
                for (Etudiant e : etudiantDAO.trouverParFiliere(Etudiant.Filiere.M2I_S1)) {
                    tableS1.addCell(String.valueOf(a++));
                    tableS1.addCell(e.getNom());
                    tableS1.addCell(e.getPrenom());
                    tableS1.addCell(e.getCne());
                    tableS1.addCell(e.getEmail());
                }
                document.add(tableS1);

                // M2I S2
                document.add(new Paragraph("Filière M2I — Semestre 2")
                        .setBold().setFontSize(13)
                        .setFontColor(ColorConstants.DARK_GRAY)
                        .setMarginBottom(8));

                Table tableS2 = new Table(UnitValue.createPercentArray(new float[]{1, 2, 2, 2, 3}))
                        .useAllAvailableWidth();

                for (String h : new String[]{"#", "Nom", "Prénom", "CNE", "Email"}) {
                    tableS2.addHeaderCell(new Cell().add(new Paragraph(h).setBold())
                            .setBackgroundColor(ColorConstants.LIGHT_GRAY));
                }

                int b = 1;
                for (Etudiant e : etudiantDAO.trouverParFiliere(Etudiant.Filiere.M2I_S2)) {
                    tableS2.addCell(String.valueOf(b++));
                    tableS2.addCell(e.getNom());
                    tableS2.addCell(e.getPrenom());
                    tableS2.addCell(e.getCne());
                    tableS2.addCell(e.getEmail());
                }
                document.add(tableS2);
            }
        }
    }
}
}
