package app.App;

public class Helper {
    public static void clearScreen() {
        System.out.print("\033[H\033[2J");
        System.out.flush();
    }

    public static void logError(String tag, Exception e) {
        System.err.println("[" + tag + "]");
        e.printStackTrace();
    }
}
