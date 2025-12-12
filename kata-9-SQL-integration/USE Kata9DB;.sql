USE Kata9DB;

CREATE TABLE Departments (

    DepartmentID INT IDENTITY(1,1) PRIMARY KEY,
    DepartmentName NVARCHAR(50)
);

CREATE TABLE Employees (
    EmployeeID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName NVARCHAR(50),
    LastName NVARCHAR(50),
    DepartmentId INT,
    FOREIGN KEY (DepartmentId) REFERENCES Departments(DepartmentID)
);

CREATE TABLE Projects (
    ProjectID INT IDENTITY(1,1) PRIMARY KEY,
    ProjectName NVARCHAR(100),
    DepartmentId INT,
    FOREIGN KEY (DepartmentId) REFERENCES Departments(DepartmentID)
);

INSERT INTO Departments (DepartmentName) VALUES
('HR'),
('IT'),
('Finance');

INSERT INTO Employees (FirstName, LastName, DepartmentId) VALUES
('Alice', 'Johnson', 2),
('Bob', 'Smith', 1),
('Charlie', 'Brown', 3);

INSERT INTO Projects (ProjectName, DepartmentId) VALUES
('Project Alpha', 2),
('Project Beta', 1),
('Project Gamma', 3),
('Project Delta', 2),
('Project Epsilon', 1),
('Project Zeta', 3),
('Project Eta', 2),
('Project Theta', 1),
('Project Iota', 3),
('Project Kappa', 2);