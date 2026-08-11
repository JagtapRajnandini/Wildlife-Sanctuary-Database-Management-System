import java.sql.SQLException;
import java.util.InputMismatchException;
import java.util.List;
import java.util.Scanner;

public class Main {
    public static void main(String[] args) {
        try (DatabaseManager db = new DatabaseManager();
             Scanner sc = new Scanner(System.in)) {
            
            System.out.println("Connected to Wildlife Sanctuary Database.");
            boolean running = true;

            while (running) {
                System.out.println("\n--- MAIN MENU ---");
                System.out.println("1. Show Table Data");
                System.out.println("2. Show Animals Born After Year");
                System.out.println("3. Show Health Records (JOIN)");
                System.out.println("4. Get Average Age Per Habitat (Procedure)");
                System.out.println("5. Get Animal Age (Function)");
                System.out.println("0. Exit");
                System.out.print("Choice: ");
                
                try {
                    int choice = sc.nextInt();
                    sc.nextLine(); // consume newline

                    switch (choice) {
                        case 1:
                            System.out.print("Enter table name (e.g., animals, staff): ");
                            String table = sc.nextLine();
                            printTable(db.getTableData(table));
                            break;
                        case 2:
                            System.out.print("Enter year: ");
                            int year = sc.nextInt();
                            printTable(db.getAnimalsBornAfter(year));
                            break;
                        case 3:
                            printTable(db.getHealthRecordDetails());
                            break;
                        case 4:
                            printTable(db.getAverageAgePerHabitat());
                            break;
                        case 5:
                            System.out.print("Enter Animal ID: ");
                            int id = sc.nextInt();
                            System.out.println("Animal Age: " + db.getAnimalAge(id));
                            break;
                        case 0:
                            running = false;
                            break;
                        default:
                            System.out.println("Invalid choice.");
                    }
                } catch (SQLException e) {
                    System.err.println("Database error: " + e.getMessage());
                } catch (IllegalArgumentException e) {
                    System.err.println("Input error: " + e.getMessage());
                } catch (InputMismatchException e) {
                    System.err.println("Please enter a valid number.");
                    sc.nextLine(); // consume the bad token
                }
            }
        } catch (SQLException e) {
            System.err.println("Failed to connect to database: " + e.getMessage());
        }
    }

    private static void printTable(List<String[]> data) {
        if (data.isEmpty()) {
            System.out.println("No records found.");
            return;
        }
        
        for (String[] row : data) {
            for (String cell : row) {
                System.out.printf("%-25s", cell);
            }
            System.out.println();
        }
    }
}