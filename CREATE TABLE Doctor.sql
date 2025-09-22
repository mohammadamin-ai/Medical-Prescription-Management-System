CREATE TABLE Doctor (
    SSN CHAR(11) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Specialty VARCHAR(100) NOT NULL,
    YearsOfExperience INTEGER NOT NULL,
    PhoneNum VARCHAR(15) NOT NULL,
    PRIMARY KEY (SSN)
);