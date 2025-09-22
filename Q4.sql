SELECT
M.tradename AS "نام تجاری",
COUNT(P.prescription_id),
SUM(P.numofunits)
FROM medicine AS M
JOIN prescription_medicine as P
ON M.tradename = P.tradename
GROUP BY M.tradename