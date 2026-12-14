<?php
$host = "localhost";
$user = "root";
$pass = "";
$db = "db_dapurmanis";

$conn = mysqli_connect($host, $user, $pass, $db);

if (!$conn) {
    die(json_encode(["error" => "Koneksi database gagal: " . mysqli_connect_error()]));
}

mysqli_set_charset($conn, "utf8mb4");
?>