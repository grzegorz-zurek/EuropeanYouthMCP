import java.sql.*;

// ponytail: direct JDBC, no ORM/connection pool
public class DbIngest {
    public static void ingest(String data, String url, String user, String password) throws SQLException {
        String dbUrl = System.getenv("DB_URL");
        try (Connection conn = DriverManager.getConnection(dbUrl, user, password)) {
            Statement stmt = conn.createStatement();
            stmt.executeUpdate("CREATE TABLE IF NOT EXISTS scraped_data (id SERIAL PRIMARY KEY, data TEXT, url TEXT, timestamp TIMESTAMP DEFAULT NOW())");
            stmt.executeUpdate(String.format("INSERT INTO scraped_data (data, url) VALUES ('%s', '%s')", 
                data.replace("'", "''"), url.replace("'", "''")));
        }
    }
}
