<!DOCTYPE html>
<html lang="en">
<head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1">
	<title>Warehouse</title>
	<link rel="stylesheet" href="forms.css">
</head>
<body>
<h2 title="Page Title">Warehouse</h2>
<form action=index.php method="POST">
<label>Look up a product:</label><br>
<input type=text name=search><br>
<button type=submit>Search</button>
</form>
</body>
</html>

<?php
require_once('db.php');

if (isset($_POST['search'])){//check if the POST request has been received
    //sqli vuln
	$sql = "SELECT productName, stock FROM Products WHERE productName LIKE '%" . $_POST['search'] . "%'";
	$result = $db->query($sql);

    //display results in-band
    echo "<center><table><tr><td>Product</td><td>Stock</td></tr>";
    foreach ($result as $row) {
        echo "<tr>" . "<td>" . $row[0] . "</td><td>" . $row[1] . "</td></tr>";
    }
    echo "</table></center>";
}
?>