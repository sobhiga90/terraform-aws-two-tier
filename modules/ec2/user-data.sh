#!/bin/bash

dnf update -y
dnf install -y httpd php php-mysqlnd

systemctl enable httpd
systemctl start httpd

cat > /var/www/html/index.php <<EOF
<?php
echo "<h1>Two Tier App Running</h1>";
?>
EOF