<?php 

session_start();
include("connect.php");

if(isset($_POST['dodaj'])){
    $item = [
        "id" => $_POST['id'],
        "nazwa" => $_POST['nazwa'],
        "cena" => $_POST['cena'],
        "ilosc" => 1
    ];

    
    if(!isset($_SESSION['koszyk'])){
        $_SESSION['koszyk'] = [];
    }


    $found = false;
    foreach($_SESSION['koszyk'] as &$produkt){
        if($produkt['id'] == $item['id']){
            $produkt['ilosc']++;
            $found = true;
            break;
        }
    }

    if(!$found){
        $_SESSION['koszyk'][] = $item;
    }
}

if(isset($_POST['usun'])){
    $id = $_POST['usun_id'];

    foreach($_SESSION['koszyk'] as $key => &$produkt){
        if($produkt['id'] == $id){
            if($produkt['ilosc'] > 1){
                $produkt['ilosc']--;
            } else {
                unset($_SESSION['koszyk'][$key]);
            }
            break;
        }
    }

    $_SESSION['koszyk'] = array_values($_SESSION['koszyk']);
}

if(isset($_POST['usun_wszystko'])){
    $id = $_POST['usun_id'];

    foreach($_SESSION['koszyk'] as $key => $produkt){
        if($produkt['id'] == $id){
            unset($_SESSION['koszyk'][$key]);
            break;
        }
    }

    $_SESSION['koszyk'] = array_values($_SESSION['koszyk']);
}

if(isset($_POST['wyczysc'])){
    unset($_SESSION['koszyk']);
}


if(isset($_POST['zamow'])){

    if(isset($_SESSION['koszyk']) && count($_SESSION['koszyk']) > 0){

        $baza = mysqli_connect("localhost", "root", "", "kebabownia");

        
        $email = $_SESSION['email'];
        $query = mysqli_query($baza, "SELECT id FROM klienci WHERE adres_email='$email'");
        $row = mysqli_fetch_assoc($query);
        $id_klienta = $row['id'];

        $id_lokalu = 1;//nie ma na razie 
        $data = date("Y-m-d H:i:s");

        foreach($_SESSION['koszyk'] as $item){

            $id_produktu = $item['id'];


            for($i = 0; $i < $item['ilosc']; $i++){
                mysqli_query($baza, "INSERT INTO zamowienia (id_klienta, id_produktu, id_lokalu, data_zamowienia)
                VALUES ('$id_klienta', '$id_produktu', '$id_lokalu', '$data')");
            }
        }


        unset($_SESSION['koszyk']);

        echo "<p>Zamówienie zostało złożone!</p>";
    }
}


?>

<!DOCTYPE html>
<html lang="pl_PL">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>homepage</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <nav>
        <table>
            <ul>
                <li><a href="">Menu</a></li>
                <li><a href="">Koszyk</a></li>
                
                <li style="float: right;"><a href="logout.php">Wyloguj</a></li>
                <li style="float: right;"><a href="">Kontakt</a></li>
                <li style="float: right;"><p>Zalogowano jako: 
                    <?php 
                         if(isset($_SESSION['email'])){
                         $email=$_SESSION['email'];
                        $querry=mysqli_query($conn, "SELECT klienci.* FROM `klienci` WHERE klienci.adres_email='$email'");
                        while($row=mysqli_fetch_array($querry)){
                            echo $row['nazwa_uzytkownika'];
                        }
                     }
                    ?>
                </p></li>
                
            </ul>
        </table>
    </nav>
    <section id="koszyk">
        
        <?php
if(isset($_SESSION['koszyk']) && count($_SESSION['koszyk']) > 0){
    echo "<table>";
    echo "<tr>
            <th>Nazwa</th>
            <th>Ilość</th>
            <th>Cena</th>
            <th></th>
          </tr>";

    foreach($_SESSION['koszyk'] as $item){
        echo "<tr>";
        echo "<td>{$item['nazwa']}</td>";
        echo "<td>{$item['ilosc']}</td>";
        echo "<td>" . ($item['cena'] * $item['ilosc']) . " zł</td>";

        echo '<td style="width: 20%;">
            <form method="POST" style="display:inline;">
                <input type="hidden" name="usun_id" value="' . $item['id'] . '">
                <input class="addItem" type="submit" name="usun" value="Usuń 1">
            </form>

            <form method="POST" style="display:inline;">
                <input type="hidden" name="usun_id" value="' . $item['id'] . '">
                <input class="addItem" type="submit" name="usun_wszystko" value="Usuń wszystko">
            </form>
        </td></tr>';
    }

    echo "</table>";

    echo '<form method="POST">
        <input class="endButton" type="submit" name="wyczysc" value="Wyczyść koszyk">
    </form>
    <form method="POST">
        <input class="endButton" type="submit" name="zamow" value="Zamów">
    </form>';
} else {
    echo "Koszyk jest pusty";
}
?>

        
    </section>

    <section id="menu">
                <?php 
                $baza = mysqli_connect("localhost", "root", "", "kebabownia");
                $zap1 = "SELECT * from menu";
                $menu = mysqli_query($baza,$zap1);
                $counter = 0;
                $fileName = "";
                if(mysqli_num_rows($menu) > 0){
                echo "<table>"; 
                    echo "<tr>
                        <th>Nazwa</th>
                        <th>Cena</th>
                        <th>Kategoria</th>
                    </tr>";

                while($rzad = mysqli_fetch_assoc($menu)){ 
                    settype($counter, "string");
                    $fileName = $counter . ".jpg";
                    echo "<tr>";
                        echo "<td>" . $rzad['nazwa'] . "</td>";
                        echo "<td>" . $rzad['cena'] . "</td>";
                        echo "<td>" . $rzad['kategoria'] . "</td>";
                        echo '<td><img src="' . $fileName . '" alt="zdjecie"></td>'; 
                        echo '<td>
                            <form method="POST">
                                <input type="hidden" name="id" value="' . $rzad['id'] . '">
                                <input type="hidden" name="nazwa" value="' . $rzad['nazwa'] . '">
                                <input type="hidden" name="cena" value="' . $rzad['cena'] . '">
                                <input class="addItem" type="submit" name="dodaj" value="Dodaj do koszyka">
                            </form>
                            </td></tr>';
                    settype($counter, "integer");
                    $counter++;
                }

                echo "</table>";
                } else {
                    echo "Brak danych w menu.";
                }
                ?>
    </section>
</body>
</html>