use FullStackCourse
--2)
--UPDATE c
--SET c.MonthlyRevenue = 
--(
--    SELECT COUNT(*) * c.MonthlyPrice
--    FROM Students s
--    WHERE s.CourseId = c.Id
--)
--FROM Courses c;

--3)
--ALTER TABLE Students
--ADD DueDate DATE;
--SELECT 
--    Id,
--    FullName,
--    CourseId,
--    DueDate,
--    DATEDIFF(DAY, GETDATE(), DueDate) AS DaysLeft
--FROM Students
--WHERE DATEDIFF(DAY, GETDATE(), DueDate) <= 3;

--4)
--SELECT 
--    Id,
--    FullName,
--    CourseId,
--    DueDate,
--    DATEDIFF(DAY, DueDate, GETDATE()) AS DaysOverdue
--FROM Students
--WHERE DueDate < CAST(GETDATE() AS DATE);
--5)
--CREATE TABLE Teachers (
--    Id INT PRIMARY KEY IDENTITY,
--    FullName VARCHAR(50),
--    BaseSalary DECIMAL(10,2) DEFAULT 0  
--);
--ALTER TABLE FullStackCourses
--ADD TeacherId INT;

--ALTER TABLE FullStackCourses
--ADD CONSTRAINT FK_Courses_Teachers FOREIGN KEY (TeacherId) REFERENCES Teachers(Id);

--SELECT 
--    t.FullName AS TeacherName,
--    t.BaseSalary,
--    ISNULL(SUM(c.MonthlyRevenue)*0.5, 0) AS BonusFromStudents,
--    t.BaseSalary + ISNULL(SUM(c.MonthlyRevenue)*0.5, 0) AS TotalSalary
--FROM Teachers t
--LEFT JOIN FullStackCourses c ON c.TeacherId = t.Id
--GROUP BY t.FullName, t.BaseSalary;
--6)
--SELECT 
--    s.Id,
--    s.FullName,
--    c.Name AS CourseName,
--    p.Name AS PackageName,
--    s.StartDate,
--    s.DueDate,
--    DATEDIFF(DAY, GETDATE(), s.DueDate) AS DaysLeft
--FROM Students s
--JOIN FullStackCourses c ON c.Id = s.CourseId
--JOIN Packages p ON p.Id = s.PackageId
--WHERE s.DueDate BETWEEN GETDATE() AND DATEADD(DAY, 30, GETDATE());
--7)
SELECT 
    c.Id AS CourseId,
    c.Name AS CourseName,
    COUNT(s.Id) AS StudentCount
FROM FullStackCourses c
LEFT JOIN Students s ON s.CourseId = c.Id
GROUP BY c.Id, c.Name;

--8)
--CREATE TABLE Packages (
--    Id INT PRIMARY KEY IDENTITY,
--    Name VARCHAR(50),
--    Price DECIMAL(10,2),
--    DurationDays INT 
--);

--SELECT 
--    s.Id,
--    s.FullName,
--    c.Name AS CourseName,
--    p.Name AS PackageName,
--    s.StartDate,
--    s.DueDate
--FROM Students s
--JOIN FullStackCourses c ON c.Id = s.CourseId
--JOIN Packages p ON p.Id = s.PackageId
--WHERE s.PackageId = 88;

--9)


select * from FullStackCourses