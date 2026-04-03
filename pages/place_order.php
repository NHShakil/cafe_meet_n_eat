<?php
session_start();
include '../config/db.php';

if(!isset($_SESSION['cart'])) {
    die("Cart empty");
}

$tokenRes = $conn->query("SELECT IFNULL(MAX(TokenNo),0)+1 as token FROM Orders");
$tokenRow = $tokenRes->fetch_assoc();
$token = $tokenRow['token'];

$total = 0;

// Insert Order
$conn->query("INSERT INTO Orders (TokenNo, Status, CreatedAt) VALUES ($token, 'Pending', NOW())");
$order_id = $conn->insert_id;

// Insert Items
foreach($_SESSION['cart'] as $pid => $qty) {

    $res = $conn->query("SELECT * FROM Products WHERE Id=$pid");
    $p = $res->fetch_assoc();

    $subtotal = $p['Price'] * $qty;
    $total += $subtotal;

    $conn->query("INSERT INTO OrderItems (OrderId, ProductId, Quantity, Price)
    VALUES ($order_id, $pid, $qty, {$p['Price']})");
}

// Update total
$conn->query("UPDATE Orders SET TotalAmount=$total WHERE Id=$order_id");

// Clear cart
unset($_SESSION['cart']);

echo "Order placed! Token No: $token";