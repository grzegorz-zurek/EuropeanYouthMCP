import com.microsoft.playwright.*;
import java.sql.*;

public class App {
    public static void main(String[] args) {
        // Playwright will auto-download browsers on first run
        try (Playwright playwright = Playwright.create()) {
            Browser browser = playwright.chromium().launch();
            System.out.println("Playwright ready!");
            browser.close();
        } catch (Exception e) {
            e.printStackTrace();
        }

        // PostgreSQL connection test
        String url = System.getenv("DB_URL");
        String user = System.getenv("DB_USER");
        String password = System.getenv("DB_PASSWORD");
        if (url != null && user != null && password != null) {
            try (Connection conn = DriverManager.getConnection(url, user, password)) {
                System.out.println("PostgreSQL connected!");
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
