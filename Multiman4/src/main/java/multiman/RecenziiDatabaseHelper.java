package multiman;

import java.sql.*;
import java.util.*;

public class RecenziiDatabaseHelper {
	
    private DatabaseHelper dbHelper = new DatabaseHelper();
    public List<Map<String, Object>> getRecenziiForMester(int idMester) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        ResultSet rs = null;
        List<Map<String, Object>> recenzii = new ArrayList<>();
        
        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT r.*, c.nume, c.prenume " +
                         "FROM recenzii r " +
                         "LEFT JOIN clienti c ON r.idClient = c.idClient " +
                         "WHERE r.idMester = ? " +
                         "ORDER BY r.data_recenzie DESC";
            
            pstmt = conn.prepareStatement(sql);
            pstmt.setInt(1, idMester);
            
            rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Map<String, Object> recenzie = new HashMap<>();
                recenzie.put("idRecenzie", rs.getInt("idRecenzie"));
                recenzie.put("rating", rs.getInt("rating"));
                recenzie.put("comentariu", rs.getString("comentariu"));
                recenzie.put("dataRecenzie", rs.getDate("data_recenzie"));
                recenzie.put("numeClient", rs.getString("prenume") + " " + rs.getString("nume"));
                
                recenzii.add(recenzie);
            }
            
            return recenzii;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        } finally {
            dbHelper.closeConnections(conn, pstmt, rs);
        }
    }
}