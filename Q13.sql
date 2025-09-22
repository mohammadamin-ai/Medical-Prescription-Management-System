SELECT
    YearData.YEAR,
    ROUND((AsprinCount.NumPrescriptionHaveAsprin * 100.0 / YearData.NumPrescription), 2) AS Percentage,
    YearData.NumPrescription
FROM
    (SELECT
        EXTRACT(YEAR FROM PR.date) AS YEAR,
        COUNT(DISTINCT PR.id) AS NumPrescription
     FROM prescription AS PR
     GROUP BY EXTRACT(YEAR FROM PR.date)
    ) AS YearData
JOIN
    (SELECT
        EXTRACT(YEAR FROM PR.date) AS YEAR,
        COUNT(DISTINCT PR.id) AS NumPrescriptionHaveAsprin
     FROM prescription AS PR
     JOIN prescription_medicine AS PM ON PR.id = PM.prescription_id
     WHERE PM.tradename = 'آسپرین' AND PM.numofunits = 1
     GROUP BY EXTRACT(YEAR FROM PR.date)
    ) AS AsprinCount
ON YearData.YEAR = AsprinCount.YEAR
ORDER BY YearData.YEAR