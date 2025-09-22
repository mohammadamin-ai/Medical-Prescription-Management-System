SELECT    
	d.SSN AS "شناسه پزشک",
    d.FirstName AS "نام پزشک",
    d.LastName AS "نام خانوادگی پزشک",
    m.TradeName AS "نام داروی گران‌قیمت",
    m.UnitPrice AS "قیمت واحد دارو"
FROM doctor D
JOIN prescription P ON D.ssn = P.doctor_ssn
JOIN prescription_medicine PM ON P.id = PM.prescription_id
JOIN medicine M ON PM.tradename = M.tradename
WHERE M.unitprice = (SELECT MAX(unitprice) FROM medicine)
