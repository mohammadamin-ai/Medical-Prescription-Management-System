WITH AvgPrice AS(
SELECT AVG(UnitPrice) AS avg_price FROM medicine
)

SELECT    
	D.SSN AS "شناسه پزشک",
    D.FirstName AS "نام پزشک",
    D.LastName AS "نام خانوادگی پزشک",
    M.TradeName AS "نام داروی گران‌قیمت",
    M.UnitPrice AS "قیمت واحد دارو"
FROM doctor D
JOIN prescription P ON D.ssn = P.doctor_ssn
JOIN prescription_medicine PM ON P.id = PM.prescription_id
JOIN medicine M ON PM.tradename = M.tradename
CROSS JOIN AvgPrice
WHERE M.unitprice > AvgPrice.avg_price
ORDER BY M.UnitPrice DESC;