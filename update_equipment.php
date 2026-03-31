<?php
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Headers: *");
header("Access-Control-Allow-Methods: *");
include "db.php";

$id = $_POST['id'];
$name = $_POST['eq_name'];
$detail = $_POST['detail'];
$num = $_POST['num'];

$sql = "UPDATE equipment 
        SET eq_name='$name', detail='$detail', num='$num'
        WHERE id='$id'";

if ($conn->query($sql)) {
    echo json_encode(["status" => "success"]);
} else {
    echo json_encode(["status" => "error"]);
}
?>