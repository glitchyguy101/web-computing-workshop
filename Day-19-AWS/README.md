# Day 19 - Full-Stack Todo App Deployment

## Workshop Minutes

- Started the hands-on deployment project for a full-stack CRUD Todo application using Express.js and Microsoft SQL Server.
- Prepared an EC2 instance for the application and database.
- Installed SQL Server and SQL Server Management Studio (SSMS).
- Created and designed the `TodoAppDB` database and application tables.
- Integrated the SQL Server database with the Express.js application.
- Prepared the application for deployment on EC2.
- Completed most setup and implementation during the session; final deployment continued in the following session.

## Shared Lab Files

- [Todo Table DDL and Sample Data Lab](./mssqlserver-todoapp-tables-ddl-practical-labs.md) - Creates the database, users, categories, and tasks tables, then inserts and verifies sample data.

## Technologies Used

- Amazon EC2
- Microsoft SQL Server
- SQL Server Management Studio
- Express.js
- Node.js
- Microsoft T-SQL

## Database Setup

The practical lab creates these database objects:

- `TodoAppDB`
- `dbo.Users`
- `dbo.Categories`
- `dbo.Tasks`

Run the SQL scripts from the shared lab in SSMS while `TodoAppDB` is selected. The lab also explains database, schema, primary key, foreign key, default, unique, identity, and check constraints.

## Deployment Checklist

1. Launch a Windows EC2 instance.
2. Configure RDP access and connect with the Windows Administrator account.
3. Install Node.js and Microsoft SQL Server.
4. Install and configure SSMS.
5. Enable SQL Server TCP/IP and port `1433`.
6. Create `TodoAppDB`, application tables, and an application login.
7. Copy the Express.js project to the EC2 instance.
8. Install npm dependencies and configure database connection variables.
9. Configure the EC2 security group to allow required application traffic.
10. Start and verify the Express.js application.