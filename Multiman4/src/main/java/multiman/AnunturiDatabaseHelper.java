package multiman;

import java.sql.*;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AnunturiDatabaseHelper {

    private DatabaseHelper dbHelper = new DatabaseHelper();

    
    public List<Map<String, String>> getAnunturiFiltrate(String specializare, String judet, String localitate, String sortBy) throws SQLException {
        List<Map<String, String>> anunturiFiltrate = new ArrayList<>();
        
        StringBuilder sql = new StringBuilder(
            "SELECT a.idAnunt, a.titlu, a.descriere, a.pret_ora, a.dataPostarii, " +
            "m.nume, m.prenume, ad.judet, ad.localitate, ad.strada, s.denumire AS specializare " +
            "FROM anunturi a " +
            "JOIN mesteri m ON a.idMester = m.idMester " +
            "LEFT JOIN adrese ad ON a.idAdresa = ad.idAdresa " +
            "LEFT JOIN specializari s ON a.idSpecializare = s.idSpecializare " +
            "WHERE a.statusAnunt = 'activ'"
        );
        
        List<Object> parameters = new ArrayList<>();
        
        if (specializare != null && !specializare.isEmpty()) {
            sql.append(" AND s.denumire = ?");
            parameters.add(specializare);
        }
        
        if (judet != null && !judet.isEmpty()) {
            sql.append(" AND ad.judet = ?");
            parameters.add(judet);
        }
        
        if (localitate != null && !localitate.isEmpty()) {
            sql.append(" AND ad.localitate = ?");
            parameters.add(localitate);
        }
        
        if (sortBy != null && !sortBy.isEmpty()) {
            switch (sortBy) {
                case "pret_asc":
                	sql.append(" ORDER BY a.pret_ora ASC");
                    break;
                case "pret_desc":
                	sql.append(" ORDER BY a.pret_ora DESC");
                    break;
                case "data_asc":
                	sql.append(" ORDER BY a.dataPostarii ASC");
                    break;
                case "data_desc":
                	sql.append(" ORDER BY a.dataPostarii DESC");
                    break;
                default:
                    // Sortare implicită
                	sql.append(" ORDER BY a.dataPostarii DESC");
            }
        } else {
            // Sortare implicită după data postării (cele mai noi primele)
        	sql.append(" ORDER BY a.dataPostarii DESC");
        }
        
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            conn = dbHelper.getConnection();
            stmt = conn.prepareStatement(sql.toString());
            
            for (int i = 0; i < parameters.size(); i++) {
                stmt.setObject(i + 1, parameters.get(i));
            }
            
            rs = stmt.executeQuery();
            
            while (rs.next()) {
                Map<String, String> anunt = new HashMap<>();
                anunt.put("idAnunt", rs.getString("idAnunt"));
                anunt.put("titlu", rs.getString("titlu"));
                anunt.put("descriere", rs.getString("descriere"));
                anunt.put("pret_ora", rs.getString("pret_ora"));
                anunt.put("dataPostarii", rs.getString("dataPostarii"));
                anunt.put("mester", rs.getString("nume") + " " + rs.getString("prenume"));
                
                String adresa = "";
                if (rs.getString("strada") != null) adresa += rs.getString("strada");
                if (rs.getString("localitate") != null) adresa += (adresa.isEmpty() ? "" : ", ") + rs.getString("localitate");
                if (rs.getString("judet") != null) adresa += (adresa.isEmpty() ? "" : ", ") + rs.getString("judet");
                anunt.put("adresa", adresa);
                
                anunt.put("specializare", rs.getString("specializare"));
                
                anunturiFiltrate.add(anunt);
            }
        } finally {
            dbHelper.closeConnections(conn, stmt, rs);
        }
        
        return anunturiFiltrate;
    }
   

   public boolean adaugaAnunt(Anunt anunt) throws SQLException {
	    Connection conn = null;
	    PreparedStatement stmt = null;

	    try {
	        conn = dbHelper.getConnection();
	        String sql = "INSERT INTO anunturi (titlu, descriere, pret_ora, idMester, idAdresa, idSpecializare, statusAnunt, dataPostarii) " +
	                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
	        stmt = conn.prepareStatement(sql);
	        stmt.setString(1, anunt.getTitlu());
	        stmt.setString(2, anunt.getDescriere() != null ? anunt.getDescriere() : "");
	        stmt.setFloat(3, anunt.getPretOra());
	        stmt.setInt(4, anunt.getIdMester());
	        stmt.setInt(5, anunt.getIdAdresa());
	        stmt.setInt(6, anunt.getIdSpecializare());
	        stmt.setString(7, anunt.getStatusAnunt());
	        stmt.setDate(8, anunt.getDataPostarii());

	        int rowsAffected = stmt.executeUpdate();
	        return rowsAffected > 0;
	    } finally {
	        dbHelper.closeConnections(conn, stmt, null);
	    }
	}
   public Map<String, Object> getAnuntById(int idAnunt) {
	    Map<String, Object> anunt = new HashMap<>();
	    try (Connection conn = dbHelper.getConnection();
	         PreparedStatement stmt = conn.prepareStatement(
	             "SELECT a.*, s.denumire AS specializare, CONCAT(m.nume, ' ', m.prenume) AS mester, " +
	             "ad.judet, ad.localitate, ad.strada, " +
	             "c.telefon " +
	             "FROM anunturi a " +
	             "JOIN specializari s ON a.idSpecializare = s.idSpecializare " +
	             "JOIN mesteri m ON a.idMester = m.idMester " +
	             "JOIN conturi c ON c.idCont = m.idCont " +
	             "JOIN adrese ad ON a.idAdresa = ad.idAdresa " +
	             "WHERE a.idAnunt = ?")) {
	        
	        stmt.setInt(1, idAnunt);
	        ResultSet rs = stmt.executeQuery();
	        
	        if (rs.next()) {
	            // Date de bază
	            anunt.put("idAnunt", rs.getInt("idAnunt"));
	            anunt.put("idMester", rs.getInt("idMester"));
	            anunt.put("titlu", rs.getString("titlu"));
	            anunt.put("descriere", rs.getString("descriere"));
	            anunt.put("pretOra", rs.getFloat("Pret_ora"));
	            anunt.put("dataPostarii", rs.getDate("dataPostarii"));
	            anunt.put("statusAnunt", rs.getString("statusAnunt"));
	            anunt.put("idAdresa", rs.getInt("idAdresa"));
	            anunt.put("idAdmin", rs.getInt("idAdmin"));
	            anunt.put("idSpecializare", rs.getInt("idSpecializare"));
	            
	            // Date pentru afișare
	            anunt.put("specializare", rs.getString("specializare"));
	            anunt.put("mester", rs.getString("mester"));
	            anunt.put("telefon", rs.getString("telefon"));
	            
	            // Construiește adresa completă
	            String adresaCompleta = rs.getString("judet") + ", " + 
	                                  rs.getString("localitate") + ", " +
	                                  rs.getString("strada");
	            anunt.put("adresaCompleta", adresaCompleta);
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return anunt;
	}

   public boolean actualizeazaAnunt(int idAnunt, String titlu, String descriere, double pretOra) {
       Connection conn = null;
       PreparedStatement pstmt = null;
       
       try {
           conn = dbHelper.getConnection();
           String sql = "UPDATE anunturi SET titlu = ?, descriere = ?, Pret_ora = ? WHERE idAnunt = ?";
           
           pstmt = conn.prepareStatement(sql);
           pstmt.setString(1, titlu);
           pstmt.setString(2, descriere);
           pstmt.setDouble(3, pretOra);
           pstmt.setInt(4, idAnunt);
           
           int rowsAffected = pstmt.executeUpdate();
           return rowsAffected > 0;
           
       } catch (SQLException e) {
           e.printStackTrace();
           return false;
       } finally {
           dbHelper.closeConnections(conn, pstmt, null);
       }
   }
   
   public boolean updateStatusAnunt(int idAnunt, String status) {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    
	    try {
	        conn = dbHelper.getConnection();
	        String sql = "UPDATE anunturi SET statusAnunt = ? WHERE idAnunt = ?";
	        
	        pstmt = conn.prepareStatement(sql);
	        pstmt.setString(1, status);
	        pstmt.setInt(2, idAnunt);
	        
	        int rowsAffected = pstmt.executeUpdate();
	        return rowsAffected > 0;
	        
	    } catch (SQLException e) {
	        System.err.println("Eroare la actualizare status anunț:");
	        e.printStackTrace();
	        return false;
	    } finally {
	        dbHelper.closeConnections(conn, pstmt, null);
	    }
	}
   
   public List<Map<String, Object>> getAnunturiByMester(int idMester) {
	    Connection conn = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    List<Map<String, Object>> anunturi = new ArrayList<>();
	    
	    try {
	        conn = dbHelper.getConnection();
	        String sql = "SELECT a.*, s.denumire as specializare " +
	                     "FROM anunturi a " +
	                     "LEFT JOIN specializari s ON a.idCategorie = s.idSpecializare " +
	                     "WHERE a.idMester = ? " +
	                     "ORDER BY a.dataPostarii DESC";
	        
	        pstmt = conn.prepareStatement(sql);
	        pstmt.setInt(1, idMester);
	        
	        rs = pstmt.executeQuery();
	        
	        while (rs.next()) {
	            Map<String, Object> anunt = new HashMap<>();
	            anunt.put("idAnunt", rs.getInt("idAnunt"));
	            anunt.put("titlu", rs.getString("titlu"));
	            anunt.put("descriere", rs.getString("descriere"));
	            anunt.put("pretOra", rs.getDouble("Pret_ora"));
	            anunt.put("status", rs.getString("status"));
	            anunt.put("dataPostarii", rs.getDate("dataPostarii"));
	            anunt.put("specializare", rs.getString("specializare"));
	            
	            anunturi.add(anunt);
	        }
	        
	        return anunturi;
	        
	    } catch (SQLException e) {
	        e.printStackTrace();
	        return null;
	    } finally {
	        dbHelper.closeConnections(conn, pstmt, rs);
	    }
	}
}
