package multiman;

import java.sql.*;
import java.util.*;

public class SpecializareDatabaseHelper {
	private final DatabaseHelper dbHelper = new DatabaseHelper();

	public List<String> getNumeSpecializare() throws SQLException {
		List<String> specializari = new ArrayList<>();
		Connection conn = null;
		PreparedStatement stmt = null;
		ResultSet rs = null;

		try {
			conn = dbHelper.getConnection();
			String sql = "SELECT denumire FROM specializari ORDER BY denumire";
			stmt = conn.prepareStatement(sql);
			rs = stmt.executeQuery();

			while (rs.next()) {
				specializari.add(rs.getString("denumire"));
			}
		} finally {
			dbHelper.closeConnections(conn, stmt, rs);
		}

		return specializari;
	}

	public List<Specializare> getSpecializari() throws SQLException {
		List<Specializare> listaSpecializari = new ArrayList<>();
		Connection conn = null;
		PreparedStatement stmt = null;
		ResultSet rs = null;

		try {
			conn = dbHelper.getConnection();
			String sql = "SELECT idSpecializare, denumire FROM specializari";
			stmt = conn.prepareStatement(sql);
			rs = stmt.executeQuery();

			while (rs.next()) {
				Specializare specializare = new Specializare();
				specializare.setIdSpecializare(rs.getInt("idSpecializare"));
				specializare.setDenumire(rs.getString("denumire"));
				listaSpecializari.add(specializare);
			}
		} finally {
			dbHelper.closeConnections(conn, stmt, rs);
		}

		return listaSpecializari;
	}

	public List<Map<String, Object>> getCereriInAsteptare() {
		List<Map<String, Object>> cereri = new ArrayList<>();
		String query = "SELECT sm.*, s.denumire, m.nume, m.prenume FROM specializari_mesteri sm "
				+ "JOIN specializari s ON sm.idSpecializare = s.idSpecializare "
				+ "JOIN mesteri m ON sm.idMester = m.idMester " + "WHERE sm.aprobat = 'in asteptare'";

		try (Connection conn = dbHelper.getConnection();
				PreparedStatement stmt = conn.prepareStatement(query);
				ResultSet rs = stmt.executeQuery()) {

			while (rs.next()) {
				Map<String, Object> cerere = new HashMap<>();
				cerere.put("idSpecializare", rs.getInt("idSpecializare"));
				cerere.put("idMester", rs.getInt("idMester"));
				cerere.put("numeMester", rs.getString("nume") + " " + rs.getString("prenume"));
				cerere.put("denumire", rs.getString("denumire"));
				cerere.put("document", rs.getBytes("document"));
				cereri.add(cerere);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return cereri;
	}

	// Accepta o cerere: adauga specializarea si modifica statusul cererii
	public boolean actualizeazaStatusCerere(int idMester, int idSpecializare, String status, int idAdmin) {
		String query = "UPDATE specializari_mesteri SET aprobat = ?, idAdmin = ? WHERE idMester = ? AND idSpecializare = ?";

		try (Connection conn = dbHelper.getConnection(); PreparedStatement stmt = conn.prepareStatement(query)) {

			stmt.setString(1, status);
			stmt.setInt(2, idAdmin);
			stmt.setInt(3, idMester);
			stmt.setInt(4, idSpecializare);

			return stmt.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return false;
	}

	// Adauga o specializare noua (generala, de catre admin)
	public boolean adaugaSpecializare(String denumire) {
        String sql = "INSERT INTO Specializari (denumire) VALUES (?)";

        try (Connection conn = dbHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, denumire);
            int rows = stmt.executeUpdate();
            return rows > 0;
        }catch (SQLIntegrityConstraintViolationException e) {
            // Denumirea există deja
            return false;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
       }
	}
        
	public String getDocumentPath(int idMester, int idSpecializare) throws Exception {
	    String documentPath = null;

	    Connection conn = null;
	    PreparedStatement stmt = null;
	    ResultSet rs = null;

	    try {
	        conn = dbHelper.getConnection();
	        String sql = "SELECT document FROM specializari_mesteri WHERE idMester = ? AND idSpecializare = ?";
	        stmt = conn.prepareStatement(sql);
	        stmt.setInt(1, idMester);
	        stmt.setInt(2, idSpecializare);
	        rs = stmt.executeQuery();

	        if (rs.next()) {
	            documentPath = rs.getString("document");  // Obține calea documentului
	        }
	    } finally {
	        dbHelper.closeConnections(conn, stmt, rs);
	    }

	    return documentPath;
	}

}