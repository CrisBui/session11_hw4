CREATE TABLE accounts (
    account_id SERIAL PRIMARY KEY,
    customer_name VARCHAR(100),
    balance NUMERIC(12, 2)
);

CREATE TABLE transactions (
    trans_id SERIAL PRIMARY KEY,
    account_id INT REFERENCES accounts(account_id),
    amount NUMERIC(12, 2),
    trans_type VARCHAR(20),
    created_at TIMESTAMP DEFAULT NOW()
);

INSERT INTO accounts (customer_name, balance) 
VALUES ('Nguyen Van A', 5000.00);

-- 1
BEGIN;

UPDATE accounts 
SET balance = balance - 1000.00 
WHERE account_id = 1 AND balance >= 1000.00;

INSERT INTO transactions (account_id, amount, trans_type) 
VALUES (1, 1000.00, 'WITHDRAW');

COMMIT;

SELECT * FROM accounts;
SELECT * FROM transactions;

-- 2
BEGIN;

UPDATE accounts 
SET balance = balance - 1000.00 
WHERE account_id = 1 AND balance >= 1000.00;

INSERT INTO transactions (account_id, amount, trans_type) 
VALUES (99, 1000.00, 'WITHDRAW');

ROLLBACK;

SELECT * FROM accounts;
SELECT * FROM transactions;

-- 3
BEGIN;
UPDATE accounts SET balance = balance - 500.00 WHERE account_id = 1 AND balance >= 500.00;
INSERT INTO transactions (account_id, amount, trans_type) VALUES (1, 500.00, 'WITHDRAW');
COMMIT;

BEGIN;
UPDATE accounts SET balance = balance - 200.00 WHERE account_id = 1 AND balance >= 200.00;
INSERT INTO transactions (account_id, amount, trans_type) VALUES (1, 200.00, 'WITHDRAW');
COMMIT;

SELECT * FROM accounts;
SELECT * FROM transactions;
