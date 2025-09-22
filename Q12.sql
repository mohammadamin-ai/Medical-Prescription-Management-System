SELECT EXTRACT(YEAR FROM pr.date) AS "سال", Count(Distinct(PM.prescription_id)) AS "تعداد نسخه‌ها"
FROM prescription AS PR 
JOIN prescription_medicine AS PM
ON PR.id = PM.prescription_id
WHERE PM.tradename = 'آسپرین' AND PM.numofunits = 1
GROUP BY EXTRACT(YEAR FROM pr.date)

