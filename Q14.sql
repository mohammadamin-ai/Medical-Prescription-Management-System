WITH CountDecay AS(SELECT FLOOR(EXTRACT(YEAR FROM Date) / 10) * 10 AS Decade,
COUNT(ID) AS TotalPrescriptions
FROM
Prescription AS PR
GROUP BY(FLOOR(EXTRACT(YEAR FROM Date) / 10)))

SELECT TotalPrescriptions AS "تعداد کل نسخه‌ها", Decade
FROM CountDecay
WHERE TotalPrescriptions = (SELECT MAX(TotalPrescriptions) FROM CountDecay)

