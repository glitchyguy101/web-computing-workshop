SELECT user_id, FullName FROM Users WHERE user_id=1;
SELECT * FROM Users WHERE FullName='Shravan Ambavale';
SELECT * FROM Tasks WHERE UserID=1;
SELECT * FROM Categories WHERE Catgory_id=3;

UPDATE Tasks Set DueDate='2026-01-08' WHERE TaskID=1;
UPDATE Tasks Set DueDate='2026-09-18' WHERE TaskID=4;
UPDATE Tasks Set DueDate='2026-06-13' WHERE TaskID=2;

SELECT * FROM Tasks WHERE TaskID=1;
SELECT * FROM Tasks WHERE TaskID=4;
SELECT * FROM Tasks WHERE TaskID=2;

SELECT * FROM Tasks ORDER BY DueDate ASC;
SELECT FullName FROM Users ORDER BY FullName ASC;

SELECT COUNT(TaskID) AS 'TOTAL ROWS' FROM Tasks;

UPDATE Tasks SET Status = 'Completed' WHERE TaskID=7;
SELECT * FROM Tasks WHERE TaskID=7;


UPDATE Tasks SET Status = 'Completed' WHERE TaskID=10;
SELECT * FROM Tasks WHERE TaskID=10;

SELECT CategoryID , COUNT(*) AS 'Total Tasks' FROM Tasks GROUP BY CategoryID;

SELECT TaskID, Title, UserID, u.FullName AS 'User Name' FROM Tasks INNER JOIN Users u ON u.user_id = UserID;

SELECT TaskID, Title, UserID, u.FullName AS 'User Name' FROM Tasks FULL OUTER JOIN Users u ON u.user_id = UserID;

SELECT TaskID, Title, UserID, u.FullName AS 'User Name', c.Catgory_id AS 'Category ID', c.CategoryName AS 'Category Name' 
FROM Tasks
INNER JOIN Users u ON u.user_id = UserID 
LEFT JOIN Categories c ON c.Catgory_id = CategoryID;

