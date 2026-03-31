<?php
header("Access-Control-Allow-Origin: *");
include "db.php";

$name = $_POST['eq_name'];
$detail = $_POST['detail'];
$num = $_POST['num'];

$imageName = "";

if (isset($_FILES['image'])) {
    $imageName = time() . "_" . $_FILES['image']['name'];
    move_uploaded_file(
        $_FILES['image']['tmp_name'],
        "images/" . $imageName
    );
}

$sql = "INSERT INTO equipment (eq_name, detail, num, image)
        VALUES ('$name', '$detail', '$num', '$imageName')";

if ($conn->query($sql)) {
    echo json_encode(["status" => "success"]);
} else {
    echo json_encode(["status" => "error"]);
}
?>