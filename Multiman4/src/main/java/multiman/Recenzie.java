package multiman;

import java.sql.*;

public class Recenzie {
    private int idRecenzie;
    private String comentariu;
    private Date dataRecenzie;
    private int idLucrare;
    private int rating;

    public int getIdRecenzie() {
        return idRecenzie;
    }

    public void setIdRecenzie(int idRecenzie) {
        this.idRecenzie = idRecenzie;
    }

    public String getComentariu() {
        return comentariu;
    }

    public void setComentariu(String comentariu) {
        this.comentariu = comentariu;
    }

    public java.sql.Date getDataRecenzie() {
        return dataRecenzie;
    }

    public void setDataRecenzie(java.sql.Date dataRecenzie) {
        this.dataRecenzie = dataRecenzie;
    }

    public int getIdLucrare() {
        return idLucrare;
    }

    public void setIdLucrare(int idLucrare) {
        this.idLucrare = idLucrare;
    }

    public int getRating() {
        return rating;
    }

    public void setRating(int rating) {
        this.rating = rating;
    }
}
