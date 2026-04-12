<!DOCTYPE html>
<html lang="pl_PL">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kebabownia</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container" id="signUp" style="display: none;">
        <h1 class="form-title">Rejestracja</h1>

        <form method="post" action="register.php">
        <div class="input_group">
            <input type="text" name="uName" id="uName" placeholder="Nazwa Użytkownika" required>
            <label for="uName">Nazwa użytkownika</label>
            <input type="email" name="email" id="email" placeholder="Email" required>
            <label for="email">Email</label>
            <input type="tel" name="telephone" id="telephone" placeholder="Tel">
            <label for="telephone">Telefon</label>
        </div>
        <div class="input_group">
            <input type="password" name="password" id="password" placeholder="Hasło" required>
            <label for="password">Hasło</label>
        </div>
        <input type="submit" class="btn" value="Zarejestruj się" name="signUp">
        </form>
        
        <div class="links">
            <p>Masz już konto?</p>
            <button id="signInButton">Zaloguj się</button>
        </div>
    </div>



    <div class="container" id="signIn">
        <h1 class="form-title">Zaloguj się</h1>
        <form method="post" action="register.php">
        <div class="input_group">
            <input type="email" name="email" id="email" placeholder="Email" required>
            <label for="email">Email</label>
        </div>
        <div class="input_group">
            <input type="password" name="password" id="password" placeholder="Hasło" required>
            <label for="password">Hasło</label>
        </div>
        <input type="submit" class="btn" value="Zaloguj się" name="signIn">
        </form>
        <div class="links">
            <p>Nie masz jeszcze konta?</p>
            <button id="signUpButton">Zarejestruj się</button>
        </div>
    </div>
    <script src="script.js"></script>
</body>
</html>