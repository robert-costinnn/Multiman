package multiman;

import java.sql.*;

public class Lucrare {
    private int idLucrare;
    private Date dataInceput;
    private Date dataFinalizare;
    private int idAnunt;
    private int idClient;
    private String statusLucrare;
    private float pretFinal;
    private int idAdresa;

    public int getIdLucrare() {
        return idLucrare;
    }

    public void setIdLucrare(int idLucrare) {
        this.idLucrare = idLucrare;
    }

    public Date getDataInceput() {
        return dataInceput;
    }

    public void setDataInceput(Date dataInceput) {
        this.dataInceput = dataInceput;
    }

    public Date getDataFinalizare() {
        return dataFinalizare;
    }

    public void setDataFinalizare(Date dataFinalizare) {
        this.dataFinalizare = dataFinalizare;
    }

    public int getIdAnunt() {
        return idAnunt;
    }

    public void setIdAnunt(int idAnunt) {
        this.idAnunt = idAnunt;
    }

    public int getIdClient() {
        return idClient;
    }

    public void setIdClient(int idClient) {
        this.idClient = idClient;
    }

    public String getStatusLucrare() {
        return statusLucrare;
    }

    public void setStatusLucrare(String statusLucrare) {
        this.statusLucrare = statusLucrare;
    }

    public float getPretFinal() {
        return pretFinal;
    }

    public void setPretFinal(float pretFinal) {
        this.pretFinal = pretFinal;
    }

    public int getIdAdresa() {
        return idAdresa;
    }

    public void setIdAdresa(int idAdresa) {
        this.idAdresa = idAdresa;
    }
}
