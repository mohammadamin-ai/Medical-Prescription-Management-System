SELECT 
P.firstname AS "نام",
P.lastname AS "نام خانوادگی",
COUNT(pr.Id) AS "تعداد نسخه‌ها"
FROM patient AS P
JOIN prescription AS PR
ON P.ssn = PR.patient_ssn
GROUP BY P.ssn
ORDER BY COUNT(pr.Id) DESC

