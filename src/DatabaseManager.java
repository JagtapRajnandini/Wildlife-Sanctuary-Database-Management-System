import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Set;

public class DatabaseManager implements AutoCloseable {
    private final Connection connection;

    private static final Set<String> ALLOWED_TABLES = Set.of(
        "animals", "species", "habitats", "staff", "health_records",
        "food_items", "feeding_log", "conservation_programs", "program_animals",
        "keeper_view", "researcher_view", "vet_view"
    );

    public DatabaseManager() throws SQLException {
        this.connection = DriverManager.getConnection(
            Config.get("DB_URL"), 
            Config.get("DB_USERNAME"), 
            Config.get("DB_PASSWORD")
        );
    }

    @Override
    public void close() throws SQLException {
        if (connection != null && !connection.isClosed()) {
            connection.close();
        }
    }

    // --- CORE EXECUTION HELPERS ---
    
    private List<String[]> executeSelect(String sql, Object... params) throws SQLException {
        List<String[]> results = new ArrayList<>();
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                ps.setObject(i + 1, params[i]);
            }
            try (ResultSet rs = ps.executeQuery()) {
                ResultSetMetaData metaData = rs.getMetaData();
                int columnCount = metaData.getColumnCount();
                
                // Add headers
                String[] headers = new String[columnCount];
                for (int i = 1; i <= columnCount; i++) {
                    headers[i - 1] = metaData.getColumnName(i);
                }
                results.add(headers);
                
                // Add rows
                while (rs.next()) {
                    String[] row = new String[columnCount];
                    for (int i = 1; i <= columnCount; i++) {
                        Object obj = rs.getObject(i);
                        row[i - 1] = (obj != null) ? obj.toString() : "NULL";
                    }
                    results.add(row);
                }
            }
        }
        return results;
    }

    private boolean executeUpdate(String sql, Object... params) throws SQLException {
        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            for (int i = 0; i < params.length; i++) {
                ps.setObject(i + 1, params[i]);
            }
            return ps.executeUpdate() > 0;
        }
    }

    // --- IMPLEMENTED QUERIES ---

    public List<String[]> getTableData(String tableName) throws SQLException {
        // Validation to prevent SQL Injection since we must use string concatenation for table names.
        // PreparedStatement cannot parameterize table names.
        if (!tableName.matches("^[a-zA-Z0-9_]+$")) {
            throw new IllegalArgumentException("Invalid table name");
        }
        if (!ALLOWED_TABLES.contains(tableName.toLowerCase())) {
            throw new IllegalArgumentException("Unknown table: " + tableName);
        }
        String sql = "SELECT * FROM " + tableName;
        try (Statement stmt = connection.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
             
             List<String[]> results = new ArrayList<>();
             ResultSetMetaData metaData = rs.getMetaData();
             int colCount = metaData.getColumnCount();
             
             String[] headers = new String[colCount];
             for (int i = 1; i <= colCount; i++) headers[i - 1] = metaData.getColumnName(i);
             results.add(headers);
             
             while (rs.next()) {
                 String[] row = new String[colCount];
                 for (int i = 1; i <= colCount; i++) {
                     Object obj = rs.getObject(i);
                     row[i - 1] = (obj != null) ? obj.toString() : "NULL";
                 }
                 results.add(row);
             }
             return results;
        }
    }

    public List<String[]> getAnimalsBornAfter(int year) throws SQLException {
        String sql = "SELECT name, YEAR(date_of_birth) AS birth_year FROM animals WHERE YEAR(date_of_birth) > ?";
        return executeSelect(sql, year);
    }

    public boolean insertAnimal(int id, String name, String dob, String gender, int speciesId, int habitatId) throws SQLException {
        String sql = "INSERT INTO animals(animal_id, name, date_of_birth, gender, species_id, habitat_id) VALUES(?,?,?,?,?,?)";
        return executeUpdate(sql, id, name, java.sql.Date.valueOf(dob), gender, speciesId, habitatId);
    }

    public List<String[]> getHealthRecordDetails() throws SQLException {
        String sql = "SELECT a.name AS animal_name, hr.diagnosis, " +
                     "s.first_name AS staff_first_name, s.role AS staff_role, hr.checkup_date " +
                     "FROM Health_Records hr " +
                     "JOIN Animals a ON hr.animal_id = a.animal_id " +
                     "LEFT JOIN Staff s ON hr.vet_id = s.staff_id";
        return executeSelect(sql);
    }

    // --- PROCEDURES AND FUNCTIONS ---

    public List<String[]> getAverageAgePerHabitat() throws SQLException {
        String sql = "{CALL GetAverageAgePerHabitat()}";
        return executeSelect(sql); 
    }

    public boolean updateAnimalHabitat(int animalId, int newHabitatId) throws SQLException {
        String sql = "{CALL UpdateAnimalHabitat(?, ?)}";
        return executeUpdate(sql, animalId, newHabitatId);
    }

    public int getAnimalAge(int animalId) throws SQLException {
        String sql = "{? = CALL GetAnimalAge(?)}";
        try (CallableStatement cs = connection.prepareCall(sql)) {
            cs.registerOutParameter(1, Types.INTEGER);
            cs.setInt(2, animalId);
            cs.execute();
            return cs.getInt(1);
        }
    }
}