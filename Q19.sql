CREATE OR REPLACE FUNCTION GetAverageAgeByDrug(drug_name VARCHAR(100))
RETURNS NUMERIC AS $$
BEGIN
    RETURN (
        SELECT AVG(EXTRACT(YEAR FROM AGE(CURRENT_DATE, Pa.DOB)))
        FROM Prescription_Medicine PM
        JOIN Prescription P ON PM.prescription_id = P.id
        JOIN Patient Pa ON P.Patient_SSN = Pa.SSN
        WHERE PM.TradeName = drug_name
    );
END;
$$ LANGUAGE plpgsql;

SELECT * FROM GetAverageAgeByDrug('آسپرین');




