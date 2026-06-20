# User creation and aceess 

Configure the database as specified below:


DATABASE: ecomdb

USER: 'ecomuser'@'localhost'

PASSWORD: ecompassword

PRIVILEGES: ALL PRIVILEGES ON *.* TO 'ecomuser'@'localhost'

Note: Run sudo mysql command to get into MYSQL shell.

```bash
CREATE DATABASE ecomdb;
CREATE USER 'ecomuser'@'localhost' IDENTIFIED BY 'ecompassword';
GRANT ALL PRIVILEGES ON *.* TO 'ecomuser'@'localhost';
FLUSH PRIVILEGES;
```
