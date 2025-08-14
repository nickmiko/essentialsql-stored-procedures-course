--Using the WHILE statement change the code block so it counts by two from 2 to 20.
CREATE PROC
  DBO.COUNT20BY2 AS BEGIN DECLARE @i INT=2;

WHILE @i<=20 BEGIN
SET
  @i=@i+2 PRINT 'Current Count:  '+CAST(@i AS VARCHAR);

END END