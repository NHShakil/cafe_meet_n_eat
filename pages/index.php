<?php include '../config/db.php'; ?>
<?php include '../partials/header.php'; ?>

<h3>Menu</h3>

<div>
<?php
$result = $conn->query("SELECT * FROM Products WHERE IsActive=1");

while($row = $result->fetch_assoc()):
?>
    <div class="product">
        <img src="<?php echo $row['ImagePath']; ?>" width="100"><br>
        <b><?php echo $row['Name']; ?></b><br>
        Tk <?php echo $row['Price']; ?><br><br>

        <form method="POST" action="cart.php">
            <input type="hidden" name="product_id" value="<?php echo $row['Id']; ?>">
            <button type="submit">Add</button>
        </form>
    </div>
<?php endwhile; ?>
</div>

<hr>
<a href="cart_view.php">View Cart</a>

<?php include '../partials/footer.php'; ?>