CREATE OR REPLACE FUNCTION GetDoctorsByMedicine(medicine_name VARCHAR(100))
RETURNS TABLE (
    FirstName VARCHAR(50),
    LastName VARCHAR(50)
) AS $$
BEGIN
    RETURN QUERY
    SELECT
        Doctor.FirstName,
        Doctor.LastName
    FROM 
        Prescription_Medicine PM
        JOIN Prescription P ON P.id = PM.prescription_id
        JOIN Doctor ON Doctor.ssn = P.doctor_ssn
    WHERE 
        LOWER(PM.TradeName) LIKE LOWER('%' || medicine_name || '%')
	GROUP BY
        Doctor.SSN;
END;
$$ LANGUAGE plpgsql; 
SELECT * FROM GetDoctorsByMedicine('آسپرین');