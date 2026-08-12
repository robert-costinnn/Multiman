package multiman;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class MesterDatabaseHelper {
	
    private DatabaseHelper dbHelper =  new DatabaseHelper();
    
    public Map<String, Object> getProfilByUsername(String username) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        Map<String, Object> profil = new HashMap<>();
        
        try {
            conn = dbHelper.getConnection();


            String sql = "SELECT m.*, s.denumire as specializare, c.username, " +
                        "(SELECT AVG(rating) FROM recenzii WHERE idMester = m.idMester) as ratingMediu, " +
                        "(SELECT COUNT(*) FROM recenzii WHERE idMester = m.idMester) as nrRecenzii " +
                        "FROM mesteri m " +
                        "LEFT JOIN specializari s ON m.idSpecializare = s.idSpecializare " +
                        "LEFT JOIN conturi c ON m.idCont = c.idCont " +
                        "WHERE c.username = ?";
            
            pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, username);
            
            rs = pstmt.executeQuery();
            
            if (rs.next()) {
                // Adaugă verificări pentru fiecare câmp
                profil.put("idMester", rs.getObject("idMester"));
                profil.put("nume", rs.getObject("nume"));
                profil.put("prenume", rs.getObject("prenume"));
                profil.put("email", rs.getObject("email"));
                profil.put("telefon", rs.getObject("telefon"));
                profil.put("specializare", rs.getObject("specializare"));
                profil.put("username", rs.getObject("username"));
                
                // Tratează câmpurile care pot fi null
                Object rating = rs.getObject("ratingMediu");
                profil.put("ratingMediu", rating != null ? ((Number)rating).doubleValue() : 0.0);
                
                Object nrRecenzii = rs.getObject("nrRecenzii");
                profil.put("nrRecenzii", nrRecenzii != null ? ((Number)nrRecenzii).intValue() : 0);
                
                // Adaugă adresele cu verificare null
                Integer idMester = (Integer)profil.get("idMester");
                if (idMester != null) {
                    profil.put("adrese", getAdresePentruMester(idMester));
                } else {
                    profil.put("adrese", new ArrayList<>());
                }
            }
            
            return profil.isEmpty() ? null : profil;
            
        } catch (SQLException e) {
            System.err.println("Eroare SQL la getProfilByUsername: " + e.getMessage());
            e.printStackTrace();
            return null;
        } finally {
        	dbHelper.closeConnections(conn, pstmt, rs);
        }
    }
	   public List<Map<String, String>> getAdresePentruMester(int idMester) throws SQLException {
	        List<Map<String, String>> adrese = new ArrayList<>();
	        Connection conn = null;
	        PreparedStatement stmt = null;
	        ResultSet rs = null;

	        try {
	            conn = dbHelper.getConnection();
	            String sql = "SELECT idAdresa, strada, localitate, judet FROM adrese WHERE idMester = ?";
	            stmt = conn.prepareStatement(sql);
	            stmt.setInt(1, idMester);
	            rs = stmt.executeQuery();

	            while (rs.next()) {
	                Map<String, String> adresa = new HashMap<>();
	                adresa.put("idAdresa", rs.getString("idAdresa"));
	                adresa.put("strada", rs.getString("strada"));
	                adresa.put("localitate", rs.getString("localitate"));
	                adresa.put("judet", rs.getString("judet"));
	                adrese.add(adresa);
	            }
	        } finally {
	            dbHelper.closeConnections(conn, stmt, rs);
	        }

	        return adrese;
	   }
}
