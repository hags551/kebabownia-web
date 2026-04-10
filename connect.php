<?php

$host = "localhost";
$user = "root";
$pass = "";
$db = "kebabownia";
$conn=new mysqli($host,$user,$pass,$db);

if($conn->connect_error){
    echo "Błąd połączenia z bazą danych".conn->connect_error;
}

?>