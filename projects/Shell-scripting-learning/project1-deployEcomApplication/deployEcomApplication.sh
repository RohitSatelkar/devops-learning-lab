#!/bin/bash
#
# Automate ECommerce Application Deployment

#######################################
# Print a message in a given color.
# Arguments:
#   Color. eg: green, red
#######################################
function print_color(){
NC="\033[0m"

case $1 in
"green") color="\033[0;32m";;
"red") color="\033[0;31m";;
"*") color="\033[0m";;
esac

 echo -e "${color} $2 ${NC}"
}

#######################################
# Check the status of a given service. If not active exit script
# Arguments:
#   Service Name. eg: firewalld, mariadb
#######################################
function check_service_status(){
  is_service_active=$(sudo systemctl is-active $1)

 if [ $is_service_active = "active" ]
 then
  print_color "green" "$1 services are up and running..."
 else
  print_color "red" "$1 services are NOT Up and running..."
  exit 1
 fi
}

#######################################
# Check the status of a firewalld rule. If not configured exit.
# Arguments:
#   Port Number. eg: 3306, 80
#######################################
function is_firewalld_rule_configured(){

  firewalld_port=$(sudo firewall-cmd --list-all --zone=public |grep ports)

  if [[ $firewalld_port == *$1* ]]
  then
    echo "Firewalld has port $1 configured"
  else
    echo "Firewalld has port $1 not  configured"
  exit 1
  fi
}

echo "-----------------Setup DATABASE Server-------------------"

#install and configuring firewalld services
print_color "green" "Installing FirewallD.."
sudo yum install -y firewalld
sudo systemctl start firewalld
sudo systemctl enable firewalld

# Check FirewallD Service is running
check_service_status firewalld



#install and configuring Mariadb services
print_color "green" "Installing Mariadb...."
sudo yum install -y mariadb-server
sudo systemctl start mariadb
sudo systemctl enable mariadb

# Check Mariadb Service is running
check_service_status mariadb

# Configure Firewall rules for Database
print_color "green" "Configure Firewall rules...."
sudo firewall-cmd --permanent --zone=public --add-port=3306/tcp
sudo firewall-cmd --reload

# Check FirewallD rule is add
is_firewalld_rule_configured 3306

# Configuring Database
print_color "green" "Configure Database...."
cat > setupDB.sql <<-EOF
CREATE DATABASE ecomdb;
CREATE USER 'ecomuser'@'localhost' IDENTIFIED BY 'ecompassword';
GRANT ALL PRIVILEGES ON *.* TO 'ecomuser'@'localhost';
FLUSH PRIVILEGES;
EOF

sudo mysql < setupDB.sql

# Loading inventory into Database
print_color "green" "Loading inventory into Database...."
cat > db-load-script.sql <<-EOF
USE ecomdb;
CREATE TABLE products (id mediumint(8) unsigned NOT NULL auto_increment,Name varchar(255) default NULL,Price varchar(255) default NULL, ImageUrl varchar(255) default NULL,PRIMARY KEY (id)) AUTO_INCREMENT=1;
INSERT INTO products (Name,Price,ImageUrl) VALUES ("Laptop","100","c-1.png"),("Drone","200","c-2.png"),("VR","300","c-3.png"),("Tablet","50","c-5.png"),("Watch","90","c-6.png"),("Phone Covers","20","c-7.png"),("Phone","80","c-8.png"),("Laptop","150","c-4.png");
EOF

sudo mysql < db-load-script.sql

print_color "green" "---------------- Setup Database Server - Finished ------------------"

print_color "green" "---------------- Setup Web Server ------------------"

#install and configuring HTTP ,PHP services
print_color "green" "install and configuring HTTP ,PHP services...."
sudo yum install -y httpd php php-mysqlnd

# Configure firewalld rules
sudo firewall-cmd --permanent --zone=public --add-port=80/tcp
sudo firewall-cmd --reload

# Check FirewallD rule is add
is_firewalld_rule_configured 80

# Update index.php
sudo sed -i 's/index.html/index.php/g' /etc/httpd/conf/httpd.conf

# Start Httpd services
sudo systemctl start httpd
sudo systemctl enable httpd

check_service_status httpd

# Download code
print_green "install GIT and Download code...."
sudo yum install -y git
sudo git clone https://github.com/kodekloudhub/learning-app-ecommerce.git /var/www/html/
sudo sed -i 's#// \(.*mysqli_connect.*\)#\1#' /var/www/html/index.php
sudo sed -i 's#// \(\$link = mysqli_connect(.*172\.20\.1\.101.*\)#\1#; s#^\(\s*\)\(\$link = mysqli_connect(\$dbHost, \$dbUser, \$dbPassword, \$dbName);\)#\1// \2#' /var/www/html/index.php

# Update index.php for database
sudo sed -i 's/172.20.1.101/localhost/g' /var/www/html/index.php

curl http://localhost