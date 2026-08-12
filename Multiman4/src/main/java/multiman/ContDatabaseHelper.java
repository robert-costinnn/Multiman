package multiman;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

public class ContDatabaseHelper {

    private DatabaseHelper dbHelper = new DatabaseHelper();


    public boolean isInputValid(String input) {
        if (input == null) return false;
        return !input.matches(".*[<>\"'].*");
    }


    public String hashPassword(String parola) throws NoSuchAlgorithmException {
        MessageDigest md = MessageDigest.getInstance("SHA-256");
        byte[] hashBytes = md.digest(parola.getBytes());
        StringBuilder sb = new StringBuilder();
        for (byte b : hashBytes) {
            sb.append(String.format("%02x", b));
        }
        return sb.toString();
    }
	public boolean creareCont(String username, String email, String parolaHashed, String telefon, String nume,
			String prenume, String tipCont) throws SQLException {
		Connection conn = null;
		PreparedStatement psCont = null;
		PreparedStatement psSubtip = null;
		ResultSet rsKeys = null;

		try {
			conn = dbHelper.getConnection();
			conn.setAutoCommit(false); // tranzacție

			// Data curentă
			java.sql.Date dataInregistrare = new java.sql.Date(System.currentTimeMillis());

			// 1. Inserare în tabela conturi cu data_inregistrare
			String sqlCont = "INSERT INTO conturi (username, email, parola, telefon, data_inregistrare) VALUES (?, ?, ?, ?, ?)";
			psCont = conn.prepareStatement(sqlCont, Statement.RETURN_GENERATED_KEYS);
			psCont.setString(1, username);
			psCont.setString(2, email);
			psCont.setString(3, parolaHashed);
			psCont.setString(4, telefon);
			psCont.setDate(5, dataInregistrare);

			int affectedRows = psCont.executeUpdate();

			if (affectedRows == 0) {
				conn.rollback();
				return false;
			}

			rsKeys = psCont.getGeneratedKeys();
			if (rsKeys.next()) {
				int idCont = rsKeys.getInt(1);

				// 2. Inserare în client sau mester
				if ("client".equalsIgnoreCase(tipCont)) {
					String sqlClient = "INSERT INTO clienti (idCont, nume, prenume) VALUES (?,?,?)";
					psSubtip = conn.prepareStatement(sqlClient);
					psSubtip.setInt(1, idCont);
					psSubtip.setString(2, nume);
					psSubtip.setString(3, prenume);
					psSubtip.executeUpdate();

				} else if ("mester".equalsIgnoreCase(tipCont)) {
					String sqlMester = "INSERT INTO mesteri (idCont, nume, prenume) VALUES (?,?,?)";
					psSubtip = conn.prepareStatement(sqlMester);
					psSubtip.setInt(1, idCont);
					psSubtip.setString(2, nume);
					psSubtip.setString(3, prenume);
					psSubtip.executeUpdate();

				} else {
					conn.rollback();
					return false; // tip cont invalid
				}
			} else {
				conn.rollback();
				return false;
			}

			conn.commit();
			return true;

		} catch (SQLException ex) {
			if (conn != null) {
				conn.rollback();
			}
			throw ex;

		} finally {
			if (rsKeys != null)
				rsKeys.close();
			if (psSubtip != null)
				psSubtip.close();
			if (psCont != null)
				psCont.close();
			if (conn != null)
				conn.close();
		}
	}

    public boolean verificareUser(String username) throws SQLException {
        String sql = "SELECT COUNT(*) FROM conturi WHERE username = ?";
        try (Connection conn = dbHelper.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    // Verifică dacă email-ul există
    public boolean verificareEmail(String email) throws SQLException {
        String sql = "SELECT COUNT(*) FROM conturi WHERE email = ?";
        try (Connection conn = dbHelper.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    public boolean validareConectare(String username, String parola) throws SQLException {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = dbHelper.getConnection();
            stmt = conn.prepareStatement("SELECT COUNT(*) FROM conturi WHERE username = ? AND parola = ?");
            stmt.setString(1, username);
            stmt.setString(2, parola);
            rs = stmt.executeQuery();

            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            return false;
        } finally {
            dbHelper.closeConnections(conn, stmt, rs);
        }
    }

    public boolean actualizareParola(Cont cont) throws SQLException, NoSuchAlgorithmException {
        String sql = "UPDATE conturi SET parola = ? WHERE email = ?";
        try (Connection conn = dbHelper.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            // Criptăm parola nouă
            String parolaHashed = hashPassword(cont.getParola());
            
            ps.setString(1, parolaHashed);
            ps.setString(2, cont.getEmail());
            
            int rowsUpdated = ps.executeUpdate();
            return rowsUpdated > 0;
        }
    }

    
    public int getIdMesterByUsername(String username) throws Exception {
        int idMester = -1;

        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT m.idMester FROM mesteri m JOIN conturi c ON m.idCont = c.idCont WHERE c.username = ?";
            stmt = conn.prepareStatement(sql);
            stmt.setString(1, username);
            rs = stmt.executeQuery();

            if (rs.next()) {
                idMester = rs.getInt("idMester");
            }
        } finally {
            dbHelper.closeConnections(conn, stmt, rs);
        }

        return idMester;
    }

    public Cont getCont(String email, String parola) throws SQLException {
        String sql = "SELECT * FROM conturi WHERE username = ? AND parola = ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = dbHelper.getConnection();

            // Hash parolei primite
            String parolaHashed;
            try {
                parolaHashed = hashPassword(parola);
            } catch (NoSuchAlgorithmException e) {
                e.printStackTrace();
                return null; // sau aruncă excepție, depinde de design
            }

            ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, parolaHashed);

            rs = ps.executeQuery();

            if (rs.next()) {
                Cont cont = new Cont();
                cont.setIdCont(rs.getInt("idCont"));
                cont.setUsername(rs.getString("username"));
                cont.setEmail(rs.getString("email"));
                cont.setParola(rs.getString("parola"));
                cont.setTelefon(rs.getString("telefon"));
                cont.setDataInregistrare(rs.getDate("data_Inregistrare"));
                return cont;
            } else {
                return null;
            }
        } finally {
            dbHelper.closeConnections(conn, ps, rs);
        }
    }

    
    public boolean esteMester(int idCont) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        boolean isMester = false;

        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT COUNT(*) FROM mesteri WHERE idCont = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, idCont);
            rs = ps.executeQuery();
            if (rs.next()) {
                isMester = rs.getInt(1) > 0;
            }
        } finally {
            dbHelper.closeConnections(conn, ps, rs);
        }

        return isMester;
    }
    
    public boolean esteClient(int idCont) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        boolean isClient = false;

        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT COUNT(*) FROM clienti WHERE idCont = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, idCont);
            rs = ps.executeQuery();
            if (rs.next()) {
            	isClient = rs.getInt(1) > 0;
            }
        } finally {
            dbHelper.closeConnections(conn, ps, rs);
        }

        return isClient;
    }
    
    public boolean esteAdmin(int idCont) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        boolean idAdmin = false;

        try {
            conn = dbHelper.getConnection();
            String sql = "SELECT COUNT(*) FROM admini WHERE idCont = ?";
            ps = conn.prepareStatement(sql);
            ps.setInt(1, idCont);
            rs = ps.executeQuery();
            if (rs.next()) {
            	idAdmin = rs.getInt(1) > 0;
            }
        } finally {
            dbHelper.closeConnections(conn, ps, rs);
        }

        return idAdmin;
    }

    public Mester getMesterById(int idCont) throws SQLException {
        String sql = "SELECT * FROM mesteri WHERE idCont = ?";
        try (Connection conn = dbHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idCont);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Mester m = new Mester();
                    m.setIdMester(rs.getInt("idMester"));
                    m.setNume(rs.getString("nume"));
                    m.setPrenume(rs.getString("prenume"));
                    return m;
                }
            }
        }
        return null;
    }

    public Client getClientById(int idCont) throws SQLException {
        String sql = "SELECT * FROM clienti WHERE idCont = ?";
        try (Connection conn = dbHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idCont);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Client c = new Client();
                    c.setIdClient(rs.getInt("idClient"));
                    c.setNume(rs.getString("nume"));
                    c.setPrenume(rs.getString("prenume"));
                    return c;
                }
            }
        }
        return null;
    }
    
    public Admin getAdminById(int idCont) throws SQLException {
        String sql = "SELECT * FROM admini WHERE idCont = ?";
        try (Connection conn = dbHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setInt(1, idCont);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Admin admin = new Admin();
                    admin.setIdAdmin(rs.getInt("idAdmin"));
                    return admin;
                }
            }
        }
        return null;
    }
    
    public Cont getContByUsername(String username) throws SQLException {
        Connection connection = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        try {
            connection = dbHelper.getConnection();
            String query = "SELECT * FROM conturi WHERE username = ?";
            stmt = connection.prepareStatement(query);
            stmt.setString(1, username);
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                Cont cont = new Cont();
                cont.setIdCont(rs.getInt("idCont"));
                cont.setUsername(rs.getString("username"));
                cont.setEmail(rs.getString("email"));
                cont.setTelefon(rs.getString("telefon"));
                cont.setDataInregistrare(rs.getDate("data_Inregistrare"));
                return cont;
            }
            return null;
        } finally {
        	dbHelper.closeConnections(connection, stmt, rs);
        }
    }

    public Object getUserDetails(int idCont) throws SQLException {
        Connection connection = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        try {
            connection = dbHelper.getConnection();
            
            // Întâi verificăm dacă e mester
            String query = "SELECT * FROM mesteri WHERE idCont = ?";
            stmt = connection.prepareStatement(query);
            stmt.setInt(1, idCont);
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                Mester mester = new Mester();
                mester.setIdMester(rs.getInt("idMester"));
                mester.setNume(rs.getString("nume"));
                mester.setPrenume(rs.getString("prenume"));
                mester.setIdCont(idCont);
                return mester;
            }
            
            // Dacă nu e mester, verificăm dacă e client
            dbHelper.closeConnections(null, stmt, rs);
            query = "SELECT * FROM clienti WHERE idCont = ?";
            stmt = connection.prepareStatement(query);
            stmt.setInt(1, idCont);
            rs = stmt.executeQuery();
            
            if (rs.next()) {
                Client client = new Client();
                client.setIdClient(rs.getInt("idClient"));
                client.setNume(rs.getString("nume"));
                client.setPrenume(rs.getString("prenume"));
                client.setIdCont(idCont);
                return client;
            }
            
            return null;
        } finally {
           dbHelper.closeConnections(connection, stmt, rs);
        }
    }
    
    public void updateCont(Cont cont) throws Exception {
        String sql = "UPDATE conturi SET email = ?, telefon = ? WHERE idCont = ?";

        try (Connection conn = dbHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, cont.getEmail());
            stmt.setString(2, cont.getTelefon());
            stmt.setInt(3, cont.getIdCont());

            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new Exception("Eroare la actualizarea contului: " + e.getMessage(), e);
        }
    }
    public void updateUserDetails(Object userDetails) throws Exception {
        if (userDetails instanceof Mester) {
            updateMester((Mester) userDetails);
        } else if (userDetails instanceof Client) {
            updateClient((Client) userDetails);
        } else {
            throw new IllegalArgumentException("Tip necunoscut de utilizator");
        }
    }
    
    private void updateMester(Mester mester) throws Exception {
        String sql = "UPDATE mesteri SET nume = ?, prenume = ? WHERE idMester = ?";

        try (Connection conn = dbHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, mester.getNume());
            stmt.setString(2, mester.getPrenume());
            stmt.setInt(3, mester.getIdMester());

            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new Exception("Eroare la actualizarea meșterului: " + e.getMessage(), e);
        }
    }

    private void updateClient(Client client) throws Exception {
        String sql = "UPDATE clienti SET nume = ?, prenume = ? WHERE idClient = ?";

        try (Connection conn = dbHelper.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {

            stmt.setString(1, client.getNume());
            stmt.setString(2, client.getPrenume());
            stmt.setInt(3, client.getIdClient());

            stmt.executeUpdate();
        } catch (SQLException e) {
            throw new Exception("Eroare la actualizarea clientului: " + e.getMessage(), e);
        }
    }

}
