<?php
session_start();
include "../config.php";
session_destroy();

echo "You have been logged out.";
?>