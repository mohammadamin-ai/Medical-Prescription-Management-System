SELECT P.firstname AS "نام بیمار",
P.lastname AS "نام خانوادگی بیمار"
FROM patient AS P
JOIN doctor AS D
ON P.primarydoctor_ssn = D.ssn
WHERE D.firstname = 'علی' AND D.lastname = 'ایرانی';