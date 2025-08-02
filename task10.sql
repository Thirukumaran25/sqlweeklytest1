create database banktransaction_db;
use banktransaction_db;


CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100)
);


INSERT INTO customers (customer_id, customer_name) VALUES
(101, 'Alice Smith'),
(102, 'Bob Johnson');



CREATE TABLE accounts (
    account_id INT PRIMARY KEY,
    customer_id INT,
    account_type VARCHAR(20), 
    balance DECIMAL(10, 2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO accounts (account_id, customer_id, account_type, balance) VALUES
(201, 101, 'Savings', 55000.00),
(202, 101, 'Current', 20000.00),
(203, 102, 'Savings', 12000.00),
(204, 102, 'Current', 0.00);



CREATE TABLE transactions (
    transaction_id INT PRIMARY KEY,
    account_id INT,
    transaction_date DATE,
    transaction_type VARCHAR(20),
    amount DECIMAL(10, 2),
    FOREIGN KEY (account_id) REFERENCES accounts(account_id)
);


INSERT INTO transactions (transaction_id, account_id, transaction_date, transaction_type, amount) VALUES
(301, 201, '2025-07-28', 'Deposit', 5000.00),
(302, 201, '2025-07-29', 'Withdrawal', 1000.00),
(303, 202, '2025-07-28', 'Deposit', 10000.00),
(304, 203, '2025-07-28', 'Deposit', 2000.00),
(305, 203, '2025-07-29', 'Withdrawal', 500.00);


SELECT
    a.account_id,
    c.customer_name,
    a.account_type
FROM accounts a
LEFT JOIN transactions t ON a.account_id = t.account_id
LEFT JOIN customers c ON a.customer_id = c.customer_id
WHERE t.transaction_id IS NULL;



SELECT
    c.customer_name,
    a.account_id,
    a.account_type,
    a.balance
FROM customers c
INNER JOIN accounts a ON c.customer_id = a.customer_id
ORDER BY c.customer_name, a.account_type;



SELECT
    c.customer_name,
    SUM(t.amount) AS total_deposits
FROM customers c
JOIN accounts a ON c.customer_id = a.customer_id
JOIN transactions t ON a.account_id = t.account_id
WHERE t.transaction_type = 'Deposit'
GROUP BY c.customer_name
ORDER BY total_deposits DESC;



SELECT
    a.account_id,
    a.balance,
    CASE
        WHEN a.balance >= 50000 THEN 'Low Risk'
        WHEN a.balance >= 10000 THEN 'Medium Risk'
        ELSE 'High Risk'
    END AS risk_level
FROM accounts a
ORDER BY a.balance DESC;



SELECT
    daily_summary.transaction_date,
    SUM(daily_summary.net_change) AS net_daily_change
FROM (
    SELECT
        transaction_date,
        SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE -amount END) AS net_change
    FROM transactions
    GROUP BY transaction_date
) AS daily_summary
GROUP BY daily_summary.transaction_date
ORDER BY daily_summary.transaction_date;




SELECT
    t.transaction_id,
    a.account_id,
    t.transaction_date,
    t.transaction_type,
    t.amount,
    'Savings' AS account_category
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
WHERE a.account_type = 'Savings'

UNION ALL

SELECT
    t.transaction_id,
    a.account_id,
    t.transaction_date,
    t.transaction_type,
    t.amount,
    'Current' AS account_category
FROM transactions t
JOIN accounts a ON t.account_id = a.account_id
WHERE a.account_type = 'Current'
ORDER BY transaction_date DESC;


