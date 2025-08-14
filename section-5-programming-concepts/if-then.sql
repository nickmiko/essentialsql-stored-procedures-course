--Write the stored procedure so if the total weight is greater than or equal to 1000, the total weight is converted from grams to kilograms, and the unit of measure changed to Kg (Kilograms).
CREATE PROC
  DBO.CALCWEIGHT AS BEGIN DECLARE @quantity AS FLOAT=10.0 DECLARE @pieceWeight AS FLOAT=15.5 -- in grams
  DECLARE @totalWeight AS FLOAT DECLARE @UoM AS VARCHAR(10)='g'
SET
  @totalWeight=@quantity*@pieceWeight -- If Total Weight is greater than 1000 then switch
  -- Weight to Kilograms and Uom to Kg.
  IF @totalWeight>='1000' BEGIN
SET
  @UoM=VARCHAR(10)='Kg'
SET
  @totalWeight=@totalWeight/1000.0 PRINT 'Total Weight:' @totalWeight END END