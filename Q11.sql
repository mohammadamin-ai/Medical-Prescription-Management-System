SELECT P.firstname, P.lastname, D.firstname, D.lastname, count(DISTINCT(PR.ID)),
STRING_AGG(TO_CHAR(pr.Date, 'YYYY-MM-DD'), '، ') AS "تاریخ‌های مراجعه", EXTRACT(YEAR FROM pr.Date) AS "سال مراجعه"
FROM patient P
JOIN prescription PR ON P.ssn = PR.patient_ssn
JOIN Doctor D ON PR.doctor_ssn = D.ssn
GROUP BY D.ssn, P.ssn, EXTRACT(YEAR FROM pr.Date)
HAVING count(DISTINCT(PR.ID)) > 2