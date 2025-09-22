SELECT P.firstname, P.lastname, M.tradename, COUNT(PR.doctor_ssn), M.genericflag
FROM patient P
JOIN prescription PR ON P.ssn = PR.patient_ssn
JOIN prescription_medicine PM ON PR.id = PM.prescription_id
JOIN medicine M ON PM.tradename = M.tradename
WHERE M.genericflag = FALSE
GROUP BY P.ssn, M.tradename
HAVING COUNT(DISTINCT PR.doctor_ssn) > 1
ORDER BY P.lastname ASC, P.firstname ASC;
