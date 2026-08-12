package multiman;

public class SpecializareMester {
    private int idSpecializare;
    private int idMester;
    private byte[] document;
    private String aprobat;
    private int idAdmin;

    public int getIdSpecializare() {
        return idSpecializare;
    }

    public void setIdSpecializare(int idSpecializare) {
        this.idSpecializare = idSpecializare;
    }

    public int getIdMester() {
        return idMester;
    }

    public void setIdMester(int idMester) {
        this.idMester = idMester;
    }

    public byte[] getDocument() {
        return document;
    }

    public void setDocument(byte[] document) {
        this.document = document;
    }

    public String getAprobat() {
        return aprobat;
    }

    public void setAprobat(String aprobat) {
        this.aprobat = aprobat;
    }

    public int getIdAdmin() {
        return idAdmin;
    }

    public void setIdAdmin(int idAdmin) {
        this.idAdmin = idAdmin;
    }
}
