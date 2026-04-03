<?php
include '../config/db.php';
include '../partials/header.php';

echo "<h3>Kitchen Orders</h3>";

$res = $conn->query("SELECT * FROM Orders WHERE Status!='Delivered' ORDER BY Id DESC");

while($row = $res->fetch_assoc()) {

    echo "<div style='border:1px solid #000; padding:10px; margin:10px;'>";
    echo "<b>Token: ".$row['TokenNo']."</b><br>";

    $items = $conn->query("SELECT p.Name, oi.Quantity 
    FROM OrderItems oi
    JOIN Products p ON p.Id = oi.ProductId
    WHERE oi.OrderId=".$row['Id']);

    while($i = $items->fetch_assoc()) {
        echo $i['Name']." x ".$i['Quantity']."<br>";
    }

    echo "<br>Status: ".$row['Status']."<br>";

    echo "<a href='update_status.php?id=".$row['Id']."'>Mark Delivered</a>";

    echo "</div>";
}

include '../partials/footer.php';