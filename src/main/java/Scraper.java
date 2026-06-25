import com.microsoft.playwright.*;

// ponytail: minimal scraper, no retries/backoff yet
public class Scraper {
    public static String scrape(String url) {
        try (Playwright playwright = Playwright.create()) {
            Browser browser = playwright.chromium().launch();
            Page page = browser.newPage();
            page.navigate(url);
            String content = page.content();
            browser.close();
            return content;
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }
}
