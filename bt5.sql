CREATE DATABASE bt5ss2;
USE bt5ss2;
CREATE TABLE user (
	user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    age INT CHECK ( age > 0 ) NOT NULL,
    email VARCHAR(200) NOT NULL UNIQUE
);


CREATE TABLE digital_wallet(
	wallet_id INT AUTO_INCREMENT PRIMARY KEY,
    balance DECIMAL(18,2) NOT NULL DEFAULT 0 CHECK ( balance >= 0 ),
    createAt DATETIME DEFAULT ( CURRENT_TIMESTAMP()),
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES user ( user_id )
);


CREATE TABLE transactions (
	transaction_id INT AUTO_INCREMENT PRIMARY KEY,
    transaction_type ENUM( 'deposit', 'withdrawal', 'payment') NOT NULL ,
	amount DECIMAL(15,2) NOT NULL CHECK (amount > 0),   
	transaction_status ENUM( 'pending', 'successful', 'unsuccessful')  NOT NULL ,
    createAt datetime DEFAULT (CURRENT_TIMESTAMP()),
    wallet_id INT,
    FOREIGN KEY (wallet_id) REFERENCES digital_wallet (wallet_id)
);