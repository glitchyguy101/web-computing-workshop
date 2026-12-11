--SQL practice.

SELECT SYSTEM_USER AS login_user; 

-- PRINTS N'ABCD' (N) IS FOR THE UNICODE CONVERSION
SELECT 'नमस्कार';
SELECT N'नमस्कार';

SELECT @@VERSION AS SQLSERVERVERSION,DB_NAME() AS CURRENTDB, SYSTEM_USER AS LOGIN_USER;

CREATE DATABASE TodoAppDB;

CREATE TABLE Users(
	user_id INT IDENTITY(1, 1) CONSTRAINT PK_USERS PRIMARY KEY,
	FullName VARCHAR(100) NOT NULL,
	Email VARCHAR(150) NOT NULL,
	CreatedAt DATETIME2
		CONSTRAINT DF_UsersCreatedAt DEFAULT GETDATE(),
	CONSTRAINT UQ_Users_Email UNIQUE (Email)
	);

CREATE TABLE dbo.Categories(
Catgory_id INT IDENTITY(1, 1) CONSTRAINT PK_Categories PRIMARY KEY,
CategoryName nvarchar(50) NOT NULL,
CONSTRAINT UQ_Categories_CategoryName UNIQUE (CategoryName)
);

CREATE TABLE Tasks(
	TaskID INT IDENTITY(1, 1) CONSTRAINT PK_Tasks PRIMARY KEY,
	Title NVARCHAR(150) NOT NULL,
	Description NVARCHAR(500) NULL,
	UserID INT NOT NULL,
	CategoryID INT NULL,
	Status NVARCHAR(20) CONSTRAINT DF_Tasks_Status DEFAULT N'Pending',
	DueDate DATE NULL,
	CreatedAt DATETIME2 
		CONSTRAINT DF_TasksCreatedAt DEFAULT GETDATE(),
	CONSTRAINT FK_Tasks_Users
		FOREIGN KEY (UserID) REFERENCES Users(user_id),
	CONSTRAINT FK_Tasks_Categories
		FOREIGN KEY (CategoryID) REFERENCES Categories(Catgory_id),
	CONSTRAINT CK_Tasks_Status
		CHECK (Status IN (N'Pending', N'IN PROGRESS', N'COMPLETED'))
);


--Data inserting

INSERT INTO Users(FullName, Email) 
	VALUES (N'Pranav Salunkhe', N'pranav@gmail.com'),
	('Soham Indulkar', 'soham@gmail.com'),
	('Parth Joshi','parth@gmail.com');


INSERT INTO Categories(CategoryName) VALUES
	('Personal'), ('Work'),('Learning'),('Shopping');

INSERT INTO Tasks(Title, Description, UserID, CategoryID, Status, DueDate) 
	VALUES ('Shoe Shopping', 'Shoes, sneakers', 3, 3, 'Completed', '2026-12-21'),
			('Grocery', 'Bread, Butter, Milk', 2, 4, 'Completed', '2026-12-21'),
			('Web-series', 'Breaking Bad', 3, 3, 'Completed', '2026-12-21'),
			('Shoe Shopping', 'Shoes, sneakers', 1, 1, 'Completed', '2026-12-21'),
			('Movies', 'Avengers-Doomsday', 2, 2, 'Completed', '2026-12-21'),
			('Shoe Shopping', 'Shoes, sneakers', 4, 4, 'Completed', '2026-12-21'),
			('Cooking', 'Biryani, Butter chicken', 2, 1, 'Pending', '2026-12-21'),
			('Shopping', 'Hoodies', 4, 2, 'Completed', '2026-12-21'),
			('Gamming', 'BGMI, FREE FIRE', 2, 3, 'Completed', '2026-12-21'),
			('Shoe Shopping', 'Shoes, sneakers', 1, 4, 'Completed', '2026-12-21');
