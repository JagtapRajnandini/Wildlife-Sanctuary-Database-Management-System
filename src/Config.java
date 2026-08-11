import java.io.FileInputStream;
import java.io.IOException;
import java.util.Properties;

public class Config {
    private static final Properties properties = new Properties();

    static {
        try (FileInputStream fis = new FileInputStream("db.properties")) {
            properties.load(fis);
        } catch (IOException e) {
            System.err.println("Critical Error: Failed to load db.properties.");
            System.err.println("Ensure the file exists in the root directory.");
            System.exit(1);
        }
    }

    public static String get(String key) {
        return properties.getProperty(key);
    }
}