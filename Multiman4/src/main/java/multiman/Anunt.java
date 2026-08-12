package multiman;

import java.sql.*;

public class Anunt {
    private int idAnunt;
    private int idMester;
    private String titlu;
    private String descriere;
    private float pretOra;
    private Date dataPostarii;
    private String statusAnunt;
    private int idAdresa;
    private int idAdmin;
	private int idSpecializare;

    public int getIdSpecializare() {
		return idSpecializare;
	}

	public void setIdSpecializare(int idSpecializare) {
		this.idSpecializare = idSpecializare;
	}

    public int getIdAnunt() {
        return idAnunt;
    }

    public void setIdAnunt(int idAnunt) {
        this.idAnunt = idAnunt;
    }

    public int getIdMester() {
        return idMester;
    }

    public void setIdMester(int idMester) {
        this.idMester = idMester;
    }

    public String getTitlu() {
        return titlu;
    }

    public void setTitlu(String titlu) {
        this.titlu = titlu;
    }

    public String getDescriere() {
        return descriere;
    }

    public void setDescriere(String descriere) {
        this.descriere = descriere;
    }

    public float getPretOra() {
        return pretOra;
    }

    public void setPretOra(float pretOra) {
        this.pretOra = pretOra;
    }

    public Date getDataPostarii() {
        return dataPostarii;
    }

    public void setDataPostarii(Date dataPostarii) {
        this.dataPostarii = dataPostarii;
    }

    public String getStatusAnunt() {
        return statusAnunt;
    }

    public void setStatusAnunt(String statusAnunt) {
        this.statusAnunt = statusAnunt;
    }

    public int getIdAdresa() {
        return idAdresa;
    }

    public void setIdAdresa(int idAdresa) {
        this.idAdresa = idAdresa;
    }

    public int getIdAdmin() {
        return idAdmin;
    }

    public void setIdAdmin(int idAdmin) {
        this.idAdmin = idAdmin;
    }
    
    public Anunt(int idMester, String titlu, String descriere, float pretOra, int idAdresa, int idSpecializare) {
        this.idMester = idMester;
        this.titlu = titlu;
        this.descriere = descriere;
        this.pretOra = pretOra;
        this.idAdresa = idAdresa;
        this.idSpecializare = idSpecializare;
        this.statusAnunt = "activ";  // valoare implicită
        this.dataPostarii = new Date(System.currentTimeMillis()); // data curentă
    }

}
