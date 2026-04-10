<?php


include 'connect.php';

if(isset($_POST['signUp'])){
    $userName=$_POST['uName'];
    $email=$_POST['email'];
    $password=$_POST['password'];
    $password=md5($password);

    $checkEmail="SELECT * From klienci where adres_email='$email'";
    $result=$conn->query($checkEmail);
    if($result->num_rows>0){
        echo "Adress email już istnieje!";
        echo '<a href="index.php"> Powrót do logowania</a>';
    }
    else{
        $insertQuery="INSERT INTO klienci(nazwa_uzytkownika, adres_email, haslo)
                        VALUES ('$userName','$email', '$password')";
                        if($conn->query($insertQuery)== TRUE){
                            header("location: index.php");
                        }
                        else{
                            echo "Error:".$conn->error;
                        }
    }
}

if(isset($_POST['signIn'])){
    $email=$_POST['email'];
    $password=$_POST['password'];
    $password=md5($password);

    $sql="SELECT * FROM klienci WHERE adres_email='$email' AND haslo='$password'";
    $result=$conn->query($sql);
    if($result->num_rows>0){
        session_start();
        $row=$result->fetch_assoc();
        $_SESSION['email']=$row['adres_email'];
        header("Location: homepage.php");
        exit();
    }
    else{
        echo "Nie znaleziono, Nieprawidłowy Email albo Hasło";
        echo '<a href="index.php"> Powrót do logowania</a>';
    }
}

?>

