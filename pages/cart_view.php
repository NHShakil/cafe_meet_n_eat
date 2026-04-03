<?php
session_start();
include '../config/db.php';
include '../partials/header.php';

$total = 0;

echo "<h3>Cart</h3>";

if(isset($_SESSION['cart'])) {

foreach($_SESSION['cart'] as $pid => $qty) {

    $res = $conn->query("SELECT * FROM Products WHERE Id=$pid");
    $p = $res->fetch_assoc();

    $subtotal = $p['Price'] * $qty;
    $total += $subtotal;

    echo $p['Name'] . " - $qty pcs - Tk $subtotal <br>";
}

echo "<br><b>Total: Tk $total</b><br><br>";
?>
<form method="POST" action="place_order.php">
    <button type="submit">Place Order</button>
</form>

<?php
} else {
    echo "Cart empty";
}

include '../partials/footer.php';
?>