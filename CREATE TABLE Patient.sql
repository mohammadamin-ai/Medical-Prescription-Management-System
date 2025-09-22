CREATE TABLE Patient (
    SSN CHAR(11) NOT NULL,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Address VARCHAR(200) NOT NULL,
    DOB DATE NOT NULL,
    PrimaryDoctor_SSN CHAR(11) NOT NULL,
    PRIMARY KEY (SSN),
    FOREIGN KEY (PrimaryDoctor_SSN) REFERENCES Doctor(SSN)
);