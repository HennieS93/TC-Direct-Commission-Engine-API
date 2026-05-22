DECLARE @DistributorId INT = 1;
DECLARE @StartDate DATE = '2026-05-01';
DECLARE @EndDate DATE = '2026-05-31';

;WITH DistributorLevels AS
(
    /*Level 0*/
    SELECT
        d.Id AS DistributorId,
        d.Name AS DistributorName,
        d.SponsorId,
        0 AS [LevelId]
    FROM Distributors d
    WHERE d.Id = @DistributorId

    UNION ALL

    /*Level 1 & Level 2*/
    SELECT
        child.Id AS DistributorId,
        child.Name AS DistributorName,
        child.SponsorId,
        parent.[LevelId] + 1 AS [LevelId]
    FROM Distributors child
	INNER JOIN DistributorLevels parent ON child.SponsorId = parent.DistributorId
    WHERE parent.[LevelId] < 2
)

SELECT
    dh.DistributorId,
    dh.DistributorName,
    dh.[LevelId],
	l.LevelName As Level,
    CAST(ISNULL(SUM(s.Amount), 0.00) AS DECIMAL(18,2)) AS TotalSales
FROM DistributorLevels dh
INNER JOIN Levels l ON dh.LevelId = l.LevelId
LEFT JOIN Sales s ON s.DistributorId = dh.DistributorId AND s.SaleDate >= @StartDate AND s.SaleDate <= @EndDate
GROUP BY
    dh.DistributorId,
    dh.DistributorName,
    dh.[LevelId],
    l.LevelName
ORDER BY
    dh.[LevelId],
    TotalSales DESC;