WITH PrescriptionDrugVariety AS(
SELECT COUNT(DISTINCT(TradeName)) AS CountDrugVariety, prescription_id
FROM Prescription_Medicine 
GROUP BY prescription_id)

SELECT
PD.CountDrugVariety AS "تنوع دارویی", PD.prescription_id, P.date, P.doctor_ssn, P.patient_ssn
FROM PrescriptionDrugVariety PD JOIN Prescription P
ON PD.prescription_id = P.id
ORDER BY "تنوع دارویی" DESC
LIMIT(9)