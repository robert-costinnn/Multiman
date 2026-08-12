package multiman;

import java.sql.*;
import java.util.*;

public class AdreseDatabaseHelper {
    
    private final DatabaseHelper dbHelper = new DatabaseHelper();


    public List<Map<String, String>> getAdrese() throws SQLException {
        List<Map<String, String>> adrese = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT DISTINCT judet, localitate FROM adrese";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();

            while (rs.next()) {
                Map<String, String> adresa = new HashMap<>();
                adresa.put("judet", rs.getString("judet"));
                adresa.put("localitate", rs.getString("localitate"));
                adrese.add(adresa);
            }
        } finally {
            dbHelper.closeConnections(conn, stmt, rs);
        }

        return adrese;
    }
 // AdreseDatabaseHelper.java
    public List<String> getDistinctJudete() throws SQLException {
        List<String> judete = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT DISTINCT judet FROM adrese ORDER BY judet";
            stmt = conn.prepareStatement(sql);
            rs = stmt.executeQuery();

            while (rs.next()) {
                judete.add(rs.getString("judet"));
            }
        } finally {
            dbHelper.closeConnections(conn, stmt, rs);
        }

        return judete;
    }

    public List<String> getLocalitatiByJudet(String judet) throws SQLException {
        List<String> localitati = new ArrayList<>();
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT DISTINCT localitate FROM adrese WHERE judet = ? ORDER BY localitate";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, judet);
            rs = stmt.executeQuery();

            while (rs.next()) {
                localitati.add(rs.getString("localitate"));
            }
        } finally {
            dbHelper.closeConnections(conn, stmt, rs);
        }

        return localitati;
    }
    
    public boolean addAdresaPentruMester(int idMester, Adresa adresa) {
        Connection conn = null;
        PreparedStatement pstmt = null;
        
        String sql = "INSERT INTO Adrese (judet, localitate, strada, idMester) VALUES (?, ?, ?, ?)";
        
        try {
            conn = dbHelper.getConnection();  // presupun că ai această metodă în dbHelper
            pstmt = conn.prepareStatement(sql);
            
            pstmt.setString(1, adresa.getJudet());
            pstmt.setString(2, adresa.getLocalitate());
            pstmt.setString(3, adresa.getStrada());
            pstmt.setInt(4, idMester);
            
            int affectedRows = pstmt.executeUpdate();
            return affectedRows > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            dbHelper.closeConnections(conn, pstmt, null);
        }
    }


}
