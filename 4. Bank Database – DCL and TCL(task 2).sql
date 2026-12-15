-- 4. Bank Database – DCL and TCL
-- Create an account table with account_id, account_holder, balance and branch. Perform the following operations:
-- Grant SELECT and INSERT permissions to a user.
-- Revoke INSERT permission.
-- Start a transaction.
-- Insert two account records.
-- Create a SAVEPOINT.
-- Update an account balance.
-- Perform ROLLBACK TO SAVEPOINT.
-- Commit the transaction.

use college;
create table accountt (
account_id INT PRIMARY KEY,
account_holder varchar(100) NOT NULL,
balance decimal(20,2),
branch varchar(100)
);

GRANT SELECT,INSERT ON accountt to "sqlclient";
REVOKE INSERT ON accountt from "sqlclient";

start transaction;
insert into accountt value(101, "Dharshan", 45000, "Indian bank Main Branch Cuddalore");
savepoint dharshan;
insert into accountt value(102, "Sriram", 100000, "State Bank Main Branch Cuddalore");
savepoint sriram;
update accountt set balance=65000 where account_id=101;
savepoint dharshanbalance;

rollback to dharshan;
rollback to sriram;
rollback to dharshanbalance;

commit;