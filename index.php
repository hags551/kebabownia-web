<!DOCTYPE html>
<html lang="pl_PL">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Register</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container" id="signUp" style="display: none;">
        <h1 class="form-title">Register</h1>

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
        <input type="submit" class="btn" value="Sign up" name="signUp">
        </form>
        
        <div class="links">
            <p>Already Have Acconut?</p>
            <button id="signInButton">Sign In</button>
        </div>
    </div>



    <div class="container" id="signIn">
        <h1 class="form-title">Sign In</h1>
        <form method="post" action="register.php">
        <div class="input_group">
            <input type="email" name="email" id="email" placeholder="Email" required>
            <label for="email">Email</label>
        </div>
        <div class="input_group">
            <input type="password" name="password" id="password" placeholder="Hasło" required>
            <label for="password">Hasło</label>
        </div>
        <input type="submit" class="btn" value="Sign In" name="signIn">
        </form>
        <div class="links">
            <p>Dont't have account yet?</p>
            <button id="signUpButton">Sign Up</button>
        </div>
    </div>
    <script src="script.js"></script>
</body>
</html>