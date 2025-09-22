WITH PatientsWithBoth AS (
    SELECT DISTINCT AspirinPatients.Patient_SSN
    FROM 
        (SELECT DISTINCT
                p.Patient_SSN
        FROM 
                Prescription p
        JOIN 
                Prescription_Medicine pm ON p.Id = pm.Prescription_Id
        WHERE 
                LOWER(pm.TradeName) LIKE '%آسپرین%') AS AspirinPatients 
    JOIN
        (SELECT DISTINCT
                p.Patient_SSN
        FROM 
                Prescription p
        JOIN 
                Prescription_Medicine pm ON p.Id = pm.Prescription_Id
        WHERE 
                LOWER(pm.TradeName) LIKE '%کلونازپام%') AS ClonazepamPatients
    ON ClonazepamPatients.Patient_SSN = AspirinPatients.Patient_SSN
)

UPDATE Prescription_Medicine pm
SET 
    TradeName = 'دیازپام'
FROM 
    Prescription p,
    PatientsWithBoth pw
WHERE 
    pm.Prescription_Id = p.Id AND
    p.Patient_SSN = pw.Patient_SSN AND
    LOWER(pm.TradeName) LIKE '%کلونازپام%';