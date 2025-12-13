import app.Controllers.LoginController;

public class Main {
    LoginController login;

    public Main() {
        this.login = new LoginController();
    }

    public void run() {
        this.login.IndexCLI();
    }

    public static void main(String[] args) {
        Main main = new Main();
        main.run();
    }
}
