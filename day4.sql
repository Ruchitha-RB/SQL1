--local temp tables #

CREATE TABLE #Localtable(
Num int
)

DECLARE @Variable int = 1
WHILE (@Variable <= 10) 
BEGIN
INSERT INTO #Localtable(Num) VALUES(@Variable)
SET @Variable = @Variable +1
END

SELECT* 
FROM #Localtable

SELECT * FROM tempdb.sys.tables

-- globaltemp tables ##


CREATE TABLE ##Globaltable2(
Num int
)

DECLARE @Variable2 int = 1
WHILE (@Variable2 <= 10)
BEGIN
INSERT INTO ##Globaltable2(Num) VALUES(@Variable2)
SET @Variable2 = @Variable2 + 1
END

SELECT*
FROM ##Globaltable2



--table variable

DECLARE @today datetime
set @today = getdate()
print @today

DECLARE @yesterday datetime
set @yesterday = getdate() - 1
print @yesterday



DECLARE @weekdays Table(
iden int identity(1,1),
Daynum int,
dayAbb varchar(20),
weekname varchar(20)
)

INSERT INTO @weekdays
VALUES
(1,'Mon','Monday'),
(2,'Tue','Tuesday'),
(3,'Wed','Wednesday'),
(4,'Thu','Thrusday'),
(5, 'Fri', 'Friday'),
(6, 'Sat', 'Saturday'),
(7, 'Sun', 'Sunday')

SELECT * FROM @weekdays
SELECT * 
FROM tempdb.sys.tables


--temp tables vs. table variables
--1. both are stored in tempdb, but tables var will be in memory only unless it gets too big
--2. scope: local/global , current batch
--4. do not use temp tables in stored procedures(supported but not recommended) or user defined functions, but we can use variables in sp or udf
    -- tables stats from temp might cause sp to be recompiled often
    --temp table always goes inside tempdb, might cause resource contention if sp is called often



    --view: virtual table that contains data from one or multiple tables

    USE AdventureWorks2025
    GO

    SELECT *

