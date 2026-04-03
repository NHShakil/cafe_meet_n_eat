<?php
include '../config/db.php';

$id = $_GET['id'];

$conn->query("UPDATE Orders SET Status='Delivered' WHERE Id=$id");

header("Location: orders.php");