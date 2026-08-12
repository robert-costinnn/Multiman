package multiman;

import java.sql.*;

public class Cont {
    private int idCont;
	private String username;
    private String email;
    private String parola;
    private String telefon;
    private Date dataInregistrare;
    
    public int getIdCont() { 
        return idCont; 
    }

    public void setIdCont(int idCont) { 
        this.idCont = idCont; 
    }
    
    public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

    public String getEmail() { 
        return email; 
    }

    public void setEmail(String email) { 
        this.email = email; 
    }

    public String getParola() { 
        return parola; 
    }

    public void setParola(String parola) { 
        this.parola = parola; 
    }

    public String getTelefon() { 
        return telefon; 
    }

    public void setTelefon(String telefon) { 
        this.telefon = telefon; 
    }

    public Date getDataInregistrare() { 
        return dataInregistrare; 
    }

    public void setDataInregistrare(Date dataInregistrare) { 
        this.dataInregistrare = dataInregistrare; 
    }

}
